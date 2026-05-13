(define (problem assembly)
  (:domain assembly)

  (:objects
    brown green pink purple red
  )

  (:init
    (arm-empty)

    (is-upright brown)
    (is-upright green)
    (not (is-upright pink))
    (is-upright purple)
    (not (is-upright red))
    (inserted brown)
    (inserted green)
    (not (inserted pink))
    (not (inserted purple))
    (not (inserted red))

    (depends-on pink brown)
    (depends-on pink brown)
    (depends-on purple green)
    (depends-on purple green)
    (depends-on red green)
    (depends-on red green)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted brown)
      (inserted green)
      (inserted pink)
      (inserted purple)
      (inserted red)
    )
  )
)
