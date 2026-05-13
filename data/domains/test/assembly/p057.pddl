(define (problem assembly)
  (:domain assembly)

  (:objects
    brown gray green yellow
  )

  (:init
    (arm-empty)

    (is-upright brown)
    (is-upright gray)
    (not (is-upright green))
    (is-upright yellow)
    (not (inserted brown))
    (not (inserted gray))
    (not (inserted green))
    (inserted yellow)

    (depends-on brown gray)
    (depends-on brown gray)
    (depends-on green gray)
    (depends-on green gray)
    (depends-on yellow brown)
    (depends-on yellow brown)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted brown)
      (inserted gray)
      (inserted green)
      (inserted yellow)
    )
  )
)
