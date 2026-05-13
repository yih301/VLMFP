(define (problem assembly)
  (:domain assembly)

  (:objects
    orange pink purple
  )

  (:init
    (arm-empty)

    (is-upright orange)
    (is-upright pink)
    (not (is-upright purple))
    (inserted orange)
    (inserted pink)
    (not (inserted purple))

    (depends-on pink orange)
    (depends-on pink orange)
    (depends-on purple orange)
    (depends-on purple orange)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted orange)
      (inserted pink)
      (inserted purple)
    )
  )
)
