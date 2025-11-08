/*
 */

#include <mcs51/8051.h>
#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>

#define LCD_CMD_INT  (*((volatile unsigned char __xdata*)0x8000))
#define LCD_CMD_BF (*((volatile unsigned char __xdata*)0x8002))
#define LCD_DATA_WR (*((volatile unsigned char __xdata*)0x8001))
#define LCD_DATA_RD (*((volatile unsigned char __xdata*)0x8003))
#define CURSOR_ON 0xF
volatile unsigned int current_row =0;
volatile unsigned int current_column =0;
volatile unsigned int HUN_msec = 0;
volatile unsigned int one_tenth_sec = 0;
volatile unsigned int sec = 0;
volatile unsigned int min = 0;
volatile int clock_running = 1;
volatile int lcd_update_flag = 1;

void lcdgotooxy(unsigned char row, unsigned char col);
void lcdputch(char cc);

//States for menu, character, string, row ,col
enum SystemState{
 STATE_MENU,
 STATE_WAIT_CHAR,
 STATE_WAIT_STRING,
 STATE_WAIT_ROW,
 STATE_WAIT_COL
 };

 volatile enum SystemState sys_state = STATE_MENU;
 char input_buffer[32];
 unsigned char input_index = 0;
 int user_row =0;
 int user_col =0;

//Getchar : Receives a character over UART
int custom_getchar(void) {
    if(RI == 1){
        RI = 0;
        return SBUF;
    } else {
    return -1;
    }
}


void Timer0_ISR(void) __interrupt(1)
{

    //Reload timer for 50msec
   /* TH0 = 0x4C;
    TL0 = 0x00;
    //printf("Interrupt?");

    if(clock_running)
    {
        HUN_msec = HUN_msec + 1;
        if(HUN_msec == 2)
        {
            HUN_msec = 0;
            P1_3 = !P1_3;
            one_tenth_sec = one_tenth_sec + 1;
            if(one_tenth_sec == 10)
            {
                one_tenth_sec = 0;
                P1_6 = !P1_6;
                sec = sec + 1;
                if(sec == 60)
                {
                    sec = 0;
                    P1_7 = !P1_7;
                    min = min +1;
                    if(min == 100)
                    {
                        min = 0;
                    }
                }
            }
        }

            lcdgotooxy(3,9);
            lcdputch((min/10) + '0');
            lcdputch((min%10) + '0');
            lcdputch(':');
            lcdputch((sec/10) + '0');
            lcdputch((sec%10) + '0');
            lcdputch('.');
            lcdputch(one_tenth_sec + '0');
        }
        TF0 = 0;*/
        TH0 = 0x4C;
        TL0 = 0x00;
printf("I");
        if(clock_running) {
            HUN_msec++;
            if(HUN_msec == 2) {
                HUN_msec = 0;
                P1_3 = !P1_3;
                one_tenth_sec++;
                if(one_tenth_sec == 10) {
                    one_tenth_sec = 0;
                    P1_6 = !P1_6;
                    sec++;
                    if(sec == 60) {
                        sec = 0;
                        P1_7 = !P1_7;
                        min++;
                        if(min == 100) min = 0;
                    }
                }
            }
        }


    lcd_update_flag = 1;

    TF0 = 0;
  //  lcd_update_flag = 1;
}


//Initializing timer to 50msec
void timer0_initialization(void) {
    TMOD &= 0xF0;
    TMOD |= 0x01;   // Timer0 mode 1

    TH0 = 0x4C;
    TL0 = 0x00;
    TF0 = 0;
    ET0 = 1;        // Enable Timer0 interrupt
    TR0 = 1;        // Start Timer0
    EA = 1;         // Enable global interrupts
}


// putchar() - required for printf() to work
int putchar(int c) {
    while (!TI);
    TI = 0;
    SBUF = c;
    return c;
}


//Getchar : Receives a character over UART
int getchar(void) {
    while (!RI);
    RI = 0;
    return SBUF;
}

void uart_init(void)
{
    TR1 = 0;          // Stop Timer 1
    SCON = 0x50;      // UART mode 1 (8-bit), enable reception
    TMOD &= 0x0F;     // Clear Timer1 control bits
    TMOD |= 0x20;     // Timer1 in mode 2 (8-bit auto-reload)
    TH1 = 0xFD;
    TL1 = 0xFD;

    TR1 = 1;          // Start Timer 1
    TI = 1;           // Set transmit flag (ready to send)
}

// Read an integer from UART input
int get_int(void) {
    char input[6];
    int i = 0;
    char ch;

    while (1) {
        ch = getchar();
        if (ch == '\r' || ch == '\n') { //if newline or carriage return received then break
            putchar('\n');
            input[i] = '\0';
            break;
        } else if (ch >= '0' && ch <= '9' && i < 5) {
            input[i++] = ch;
            putchar(ch);
        } else{
        printf("Please enter a digit \r \n");
    }
}
    return atoi(input); //converts string to integer
}
int hex_to_int(char *hex_str) {
    int result = 0;
    int i = 0;

    // Loop through each character in the string
    while (hex_str[i] != '\0') {
        result = result << 4;  // Shift left by 4 bits

        // Convert the current hex character to its integer equivalent
        if (hex_str[i] >= '0' && hex_str[i] <= '9') {
            result = result + hex_str[i] - '0';
        } else if (hex_str[i] >= 'A' && hex_str[i] <= 'F') {
            result = result + hex_str[i] - 'A' + 10;
        } else if (hex_str[i] >= 'a' && hex_str[i] <= 'f') {
            result = result + hex_str[i] - 'a' + 10;
        } else {
            return -1;
        }
        i++;
    }
    return result;
}
//https://cboard.cprogramming.com/c-programming/96818-convert-string-hexadecimal.html
int get_hex_int_value(void) {
    char input[6];
    int i = 0;
    char ch;

    while (1) {
        ch = getchar();   // waits for char
        putchar(ch);      // echo back

        if (ch == '\r' || ch == '\n') {   // Enter pressed
            input[i] = '\0';
            break;
        }
        else if (((ch >= '0' && ch <= '9') ||
                  (ch >= 'A' && ch <= 'F') ||
                  (ch >= 'a' && ch <= 'f')) && i < 5) {
            input[i++] = ch;
        }
        else {
            printf("\r\nPlease enter a valid Hex value\r\n");
        }
    }

    int result = hex_to_int(input);
    if (result == -1)
        printf("Invalid hexadecimal input.\r\n");

    return result;
}

void delay_ms(unsigned int ms)
{
    P1_1 = !P1_1;
    for(unsigned int i = 0; i< ms; i++)
    {


        TMOD = TMOD & 0xF0;
        TMOD = TMOD | 0x01; //Timer 0 mode 1
        //65536 - ((time required for delay (1ms in our case)/ Tosc)
        TH0 = 0xFC;
        TL0 = 0x77;
        TR0 = 1; //Start Timer 0
        while(TF0 == 0);
        TR0 = 0;
        TF0 = 0;

    }
    P1_1 = !P1_1;
}

void lcdbusywait(void) {
    unsigned char status;
    do {
        status = LCD_CMD_BF;         // Read busy flag MOVX A,@DPTR
    } while (status & 0x80);      // Wait until not busy
}

void lcdcmd(unsigned char cmd) {
    lcdbusywait();
    LCD_CMD_INT = cmd;  // Write MOVX @DPTR,A
}




void lcdgotoaddr(unsigned char addr)
{

    lcdbusywait();
    LCD_CMD_INT = (0x80 | addr);
}
void lcdputch(char cc) {
    lcdbusywait();
    LCD_DATA_WR = cc;
}
void lcdgotooxy(unsigned char row, unsigned char col)
{

    unsigned char address;

    if(lcd_update_flag == 1)
    {
            address = 0x50 +col;
    }else{
    if(row == 0)
    {
        address = 0x00 + col;
    }else if(row == 1)
    {
        address = 0x040 + col;
    }else if(row == 2)
    {
        address = 0x10 + col;
    }else
    {
        printf("Enter a reasonable coordinate by retrying only 0-2 allowed\r\n");
        return;
    }
    }
    lcdgotoaddr(address);
    current_row = row;
    current_column = col;
}

void lcdputstr(char *ss)
{
   while(*ss != '\0')
   {
       if(*ss == '\n')
       {
           current_row++;
           current_column =0;
           if(current_row > 2)
           {
               current_row = 0;
           }
       }else{

           lcdgotooxy(current_row, current_column);
           lcdputch(*ss);
           current_column++;

           if((current_column > 15))
           {
               current_column =0;
               current_row++;
               if(current_row >2)
               {
                   current_row = 0;
               }
           }
       }
       ss++;
   }
}

void lcdclear(void)__critical
{
   // EA =0;
    lcdcmd(0x01);
    delay_ms(2);
    lcdgotooxy(0,0); //Move to Left Edge of LCD
   // EA = 1;
}

void lcdinit(void) {
    //Wait for more than 15ms
    delay_ms(30);
    LCD_CMD_INT = 0x30;
    //Wait for more than 4.1ms
    delay_ms(70);
    LCD_CMD_INT = 0x30;
    //Wait for more than 100us
    delay_ms(30);

    LCD_CMD_INT = 0x30;
    lcdbusywait();
    lcdcmd(0x38);   // Function set: 8-bit, 2 lines, 5x7 dots
    lcdcmd(0x08);
    lcdcmd(0x0c);   // Display ON, cursor OFF
    lcdcmd(0x0F);   // Function Cursor ON
    lcdcmd(0x06);   // Entry mode set (auto-increment)
    lcdcmd(0x01); //Clear screen
    printf("LCD Initialization Completed");
}

void lcd_user_interface(void)
{

    printf("\r\n LCD User Interface \r\n");
    printf("Enter 1 to print a character \r\n");
    printf("Enter 2 to input a string to print \r\n");
    printf("Enter 3 to Clear the LCD screen \r\n");
    printf("Enter 4 to Move cursor to a specific row and column \r\n");
    printf("Enter 5 Stop the Clock...... \r\n");
    printf("Enter 6 Restart the clock from its current time...... \r\n");
    printf("Enter 7 Reset the clock to 00.00.0...... \r\n");
    printf("Enter 8 Exit...... \r\n");
}
void main(void) {
    uart_init();
    delay_ms(40);
    lcdinit();
    lcdcmd(0x0C);
    lcdclear();
    printf("Stuck 8");
    lcdgotooxy(0,0);
    printf("Stuck 9");
    lcdputstr("LCD Clock");
    printf("Stuck 10");
    timer0_initialization();
    EA = 0;
    printf("Stuck 11");
    EA =1;
    lcd_user_interface();
    lcdgotooxy(0,0);
    while(1){
    if(lcd_update_flag) {
        unsigned char saved_row = current_row;
        unsigned char saved_col = current_column;
        lcdgotooxy(3,9);
        lcdputch((min/10) + '0');
        lcdputch((min%10) + '0');
        lcdputch(':');
        lcdputch((sec/10) + '0');
        lcdputch((sec%10) + '0');
        lcdputch('.');
        lcdputch(one_tenth_sec + '0');
        lcdgotooxy(saved_row, saved_col);//Restore older cursor values
        lcd_update_flag = 0;

    }

            //lcd_user_interface();

            int choice = custom_getchar();
            if(choice == -1)continue;

            switch(sys_state)
            {
        case STATE_MENU:
            switch(choice){
            case '1':
                {
                    printf("Enter a character to print:");
                    sys_state = STATE_WAIT_CHAR;
                    break;
                }
            case '2':
                {
                    printf("Enter a string to print:");
                    input_index = 0;
                    sys_state = STATE_WAIT_STRING;
                    break;
                }
            case '3':
                {
                    lcdclear();
                    ET0 = 1;        // Enable Timer0 interrupt
                    TR0 = 1;        // Start Timer0
                    EA = 1;
                    break;
                }
            case '4':
                {
                    printf("Enter a row (0-3) at which the cursor needs to be present\r\n");
                    input_index = 0;
                    sys_state = STATE_WAIT_ROW;
                    break;
                }

            case '5':
                {
                    printf("Stop................\r\n");
                    clock_running = 0;
                    break;
                }
            case '6':
                {
                    printf("Restart................\r\n");
                    clock_running = 1;
                    break;
                }
            case '7':
                {
                    // Reset
                    printf("Reset................\r\n");
                    HUN_msec = 0;
                    one_tenth_sec = 0;
                    sec = 0;
                    min = 0;
                    break;
                }
            case '8':
                {

                    printf("Exiting................\r\n");
                    return;
                }
            default:
                printf("Invalid option, Retry \r\n");
                break;
            }
            break;

            case STATE_WAIT_CHAR:
                lcdgotooxy(current_row, current_column);
                lcdputch(choice);
                current_column++;
                printf("Character %c printed \r\n", choice);
                sys_state = STATE_MENU;
                lcd_user_interface();
                break;

            case STATE_WAIT_STRING:
                if(choice == '\r' || choice =='\n'){
                    input_buffer[input_index] = '\0';
                    lcdputstr(input_buffer);
                    sys_state =STATE_MENU;
                    lcd_user_interface();
                }else{
                if(input_index < sizeof(input_buffer) - 1)
                    {
                        input_buffer[input_index++] =choice;
                        putchar(choice);
                    }
                }
                break;

            case STATE_WAIT_ROW:
                if(choice == '\r' || choice =='\n')
                {
                    input_buffer[input_index] = '\0';
                    user_row = atoi(input_buffer);
                    if(user_row>2){
                        printf("Row 3 Reserved for clock\r\n");
                        sys_state = STATE_MENU;
                        lcd_user_interface();
                        break;
                    }
                    printf("\r\nEnter Column (0-15)");
                    input_index = 0;
                    sys_state =STATE_WAIT_COL;

                }else if(choice >= '0' && choice <='9' && input_index<sizeof(input_buffer)-1)
                {
                    input_buffer[input_index++] = choice;
                    putchar(choice);
                }
                break;

            case STATE_WAIT_COL:
                if(choice == '\r' || choice =='\n')
                {
                    input_buffer[input_index] = '\0';
                    user_col = atoi(input_buffer);
                    lcdgotooxy(user_row, user_col);
                    printf("\r\ncursor moved\r\n)");
                    sys_state = STATE_MENU;
                    lcd_user_interface();
                    input_index = 0;
                }else if(choice >= '0' && choice <='9' && input_index<sizeof(input_buffer)-1)
                {
                    input_buffer[input_index++] = choice;
                    putchar(choice);
                }
                break;
                   default:
                    sys_state =STATE_MENU;
                    break;
                }

}

}
