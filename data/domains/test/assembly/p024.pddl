(define (problem assembly)
  (:domain assembly)

  (:objects
    brown gray pink red
  )

  (:init
    (arm-empty)

    (is-upright brown)
    (is-upright gray)
    (is-upright pink)
    (is-upright red)
    (not (inserted brown))
    (inserted gray)
    (inserted pink)
    (not (inserted red))

    (depends-on gray brown)
    (depends-on gray brown)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted brown)
      (inserted gray)
      (inserted pink)
      (inserted red)
    )
  )
)
