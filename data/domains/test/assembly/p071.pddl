(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown gray pink yellow
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright brown)
    (is-upright gray)
    (is-upright pink)
    (is-upright yellow)
    (inserted blue)
    (inserted brown)
    (not (inserted gray))
    (inserted pink)
    (inserted yellow)

    (depends-on brown blue)
    (depends-on brown blue)
    (depends-on yellow brown)
    (depends-on yellow brown)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted brown)
      (inserted gray)
      (inserted pink)
      (inserted yellow)
    )
  )
)
