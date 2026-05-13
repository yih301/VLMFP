(define (problem assembly)
  (:domain assembly)

  (:objects
    blue pink red yellow
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright pink)
    (not (is-upright red))
    (is-upright yellow)
    (not (inserted blue))
    (inserted pink)
    (not (inserted red))
    (not (inserted yellow))
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted pink)
      (inserted red)
      (inserted yellow)
    )
  )
)
