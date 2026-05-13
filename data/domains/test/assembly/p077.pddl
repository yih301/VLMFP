(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown pink purple red yellow
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright brown)
    (not (is-upright pink))
    (is-upright purple)
    (is-upright red)
    (is-upright yellow)
    (not (inserted blue))
    (inserted brown)
    (not (inserted pink))
    (inserted purple)
    (not (inserted red))
    (inserted yellow)

    (depends-on blue yellow)
    (depends-on blue yellow)
    (depends-on brown blue)
    (depends-on brown blue)
    (depends-on pink brown)
    (depends-on pink brown)
    (depends-on red blue)
    (depends-on red blue)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted brown)
      (inserted pink)
      (inserted purple)
      (inserted red)
      (inserted yellow)
    )
  )
)
