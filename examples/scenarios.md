# ARA 4070 · Planner — Example scenarios

Worked examples for the Planner role. Recreate any of them in `index.html` or model them with the Crystal core in `src/ara4070.cr`.

## 1. Neon arcade birthday (EN)

- **Theme:** retro arcade, neon palette, chiptune playlist.
- **Guests:** 24 · **Budget:** 900 · **Lead time:** 3 weeks.
- **Tasks:** book the venue, order pixel-art cake, build the playlist, print score cards, set up photo corner, confirm RSVPs.
- **Planner tip:** split tasks by week so nothing lands on the final day.

## 2. Festa junina no quintal (PT)

- **Tema:** festa junina, bandeirinhas, quadrilha e comidas típicas.
- **Convidados:** 40 · **Orçamento:** 1500 · **Prazo:** 4 semanas.
- **Tarefas:** montar a fogueira cenográfica, encomendar pamonha e canjica, contratar o sanfoneiro, preparar o correio elegante, confirmar presença.
- **Dica do Planner:** defina um responsável por cada barraca.

## 3. Noche de cine bajo las estrellas (ES)

- **Tema:** cine al aire libre, mantas, palomitas y clásicos.
- **Invitados:** 16 · **Presupuesto:** 600 · **Plazo:** 2 semanas.
- **Tareas:** probar el proyector, elegir la película por votación, preparar el menú, organizar los asientos, plan B si llueve.
- **Consejo del Planner:** prueba el equipo una semana antes, no el mismo día.

## 4. Crystal core walkthrough

```sh
crystal run src/demo.cr   # prints a sample themed-party plan
crystal spec              # verifies the Planner core
node tests/run.mjs        # smoke-tests the web interface
```

Adapt the numbers, themes and task lists to your own celebration — the Planner keeps the plan local-first and trilingual (EN/PT/ES).
