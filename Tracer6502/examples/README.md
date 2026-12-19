# Examples written in ActionC for testing Tracer6502

| Example             | Description                                                         |
|---------------------|---------------------------------------------------------------------|
| `empty.act`         | empty procedure                                                     |
| `color.act`         | setting background color                                            |
| `sprite.act`        | displaying sprite                                                   |
| `branches.act`      | branches (page cross)                                               |
| `page_cross.act`    | reading (page cross)                                                |
| `fill_screen_1.act` | fill 5 screen lines in GR.0: using POKE procedure                   |
| `fill_screen_2.act` | fill 5 screen lines in GR.0: via  via pointer to CARD               |
| `fill_screen_3.act` | fill 5 screen lines in GR.0: via pointer to BYTE                    |
| `fill_screen_4.act` | fill 5 screen lines in GR.0: via pointer to BYTE, optimized counter |
| `fill_screen_5.act` | fill 5 screen lines in GR.0: optimized, counting up                 |
| `fill_screen_6.act` | fill 5 screen lines in GR.0: optimized, counting down               |
| `fill_screen_7.act` | fill 5 screen lines in GR.0: subroutine in assembly                 |
| `fill_screen_8.act` | fill 5 screen lines in GR.0: different subroutine in assembly       |
| `fill_screen_9.act` | fill 5 screen lines in GR.0: self-modified variant                  |
