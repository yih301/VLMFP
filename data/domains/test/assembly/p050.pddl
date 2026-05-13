(define (problem assembly)
  (:domain assembly)

  (:objects
    brown gray red
  )

  (:init
    (arm-empty)

    (is-upright brown)
    (not (is-upright gray))
    (is-upright red)
    (inserted brown)
    (not (inserted gray))
    (inserted red)

    (depends-on brown gray)
    (depends-on brown gray)
    (depends-on red gray)
    (depends-on red gray)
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
