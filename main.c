#include "pico/stdlib.h"

// boards/pico2.h: GPIO 25
#define LED_PIN PICO_DEFAULT_LED_PIN

int main(void) {
    gpio_init(LED_PIN);
    gpio_set_dir(LED_PIN, GPIO_OUT);

    while (true) {
        gpio_put(LED_PIN, 1);
        sleep_ms(1000);
        gpio_put(LED_PIN, 0);
        sleep_ms(1000);
    }
}
