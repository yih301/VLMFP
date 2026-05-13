(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown gray pink
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright brown)
    (not (is-upright gray))
    (is-upright pink)
    (inserted blue)
    (inserted brown)
    (not (inserted gray))
    (inserted pink)

    (depends-on blue pink)
    (depends-on blue pink)
    (depends-on brown gray)
    (depends-on brown gray)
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
    )
  )
)
