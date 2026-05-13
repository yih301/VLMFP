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
    (is-upright pink)
    (not (is-upright purple))
    (not (is-upright red))
    (inserted blue)
    (not (inserted brown))
    (not (inserted green))
    (not (inserted pink))
    (not (inserted purple))
    (not (inserted red))

    (depends-on brown green)
    (depends-on brown green)
    (depends-on pink green)
    (depends-on pink green)
    (depends-on red brown)
    (depends-on red brown)
    (depends-on blue pink)
    (depends-on blue pink)
    (depends-on purple pink)
    (depends-on purple pink)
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
