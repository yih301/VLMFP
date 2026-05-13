(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown green pink purple red
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (not (is-upright brown))
    (not (is-upright green))
    (not (is-upright pink))
    (is-upright purple)
    (is-upright red)
    (not (inserted blue))
    (not (inserted brown))
    (not (inserted green))
    (not (inserted pink))
    (not (inserted purple))
    (inserted red)

    (depends-on brown blue)
    (depends-on brown blue)
    (depends-on green blue)
    (depends-on green blue)
    (depends-on pink brown)
    (depends-on pink brown)
    (depends-on red green)
    (depends-on red green)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted brown)
      (inserted green)
      (inserted pink)
      (inserted purple)
      (inserted red)
    )
  )
)
