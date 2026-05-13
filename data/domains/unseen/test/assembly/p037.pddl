(define (problem assembly)
  (:domain assembly)

  (:objects
    brown green orange pink purple
  )

  (:init
    (arm-empty)

    (is-upright brown)
    (is-upright green)
    (is-upright orange)
    (is-upright pink)
    (is-upright purple)
    (inserted brown)
    (inserted green)
    (inserted orange)
    (inserted pink)
    (not (inserted purple))

    (depends-on brown orange)
    (depends-on brown orange)
    (depends-on green orange)
    (depends-on green orange)
    (depends-on pink orange)
    (depends-on pink orange)
    (depends-on purple brown)
    (depends-on purple brown)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted brown)
      (inserted green)
      (inserted orange)
      (inserted pink)
      (inserted purple)
    )
  )
)
