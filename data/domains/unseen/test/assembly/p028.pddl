(define (problem assembly)
  (:domain assembly)

  (:objects
    brown orange pink purple
  )

  (:init
    (arm-empty)

    (is-upright brown)
    (is-upright orange)
    (is-upright pink)
    (is-upright purple)
    (inserted brown)
    (inserted orange)
    (inserted pink)
    (not (inserted purple))

    (depends-on orange pink)
    (depends-on orange pink)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted brown)
      (inserted orange)
      (inserted pink)
      (inserted purple)
    )
  )
)
