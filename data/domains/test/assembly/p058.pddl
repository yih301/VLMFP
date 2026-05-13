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
    (inserted gray)
    (inserted pink)
    (not (inserted yellow))

    (depends-on brown blue)
    (depends-on brown blue)
    (depends-on gray blue)
    (depends-on gray blue)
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
