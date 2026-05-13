(define (problem assembly)
  (:domain assembly)

  (:objects
    brown orange pink purple red
  )

  (:init
    (arm-empty)

    (is-upright brown)
    (is-upright orange)
    (is-upright pink)
    (is-upright purple)
    (is-upright red)
    (inserted brown)
    (inserted orange)
    (not (inserted pink))
    (inserted purple)
    (inserted red)

    (depends-on purple orange)
    (depends-on purple orange)
    (depends-on brown red)
    (depends-on brown red)
    (depends-on pink purple)
    (depends-on pink purple)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted brown)
      (inserted orange)
      (inserted pink)
      (inserted purple)
      (inserted red)
    )
  )
)
