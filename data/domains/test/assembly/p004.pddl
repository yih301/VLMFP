(define (problem assembly)
  (:domain assembly)

  (:objects
    brown gray red
  )

  (:init
    (arm-empty)

    (is-upright brown)
    (is-upright gray)
    (not (is-upright red))
    (inserted brown)
    (inserted gray)
    (not (inserted red))

    (depends-on gray red)
    (depends-on gray red)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted brown)
      (inserted gray)
      (inserted red)
    )
  )
)
