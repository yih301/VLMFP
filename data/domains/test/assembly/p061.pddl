(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown gray red
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright brown)
    (is-upright gray)
    (is-upright red)
    (not (inserted blue))
    (not (inserted brown))
    (inserted gray)
    (not (inserted red))
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted brown)
      (inserted gray)
      (inserted red)
    )
  )
)
