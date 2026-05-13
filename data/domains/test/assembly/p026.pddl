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
    (not (is-upright purple))
    (inserted brown)
    (inserted orange)
    (inserted pink)
    (not (inserted purple))

    (depends-on brown pink)
    (depends-on brown pink)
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
