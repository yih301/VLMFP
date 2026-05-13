(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown orange pink purple
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright brown)
    (is-upright orange)
    (is-upright pink)
    (not (is-upright purple))
    (inserted blue)
    (inserted brown)
    (inserted orange)
    (inserted pink)
    (not (inserted purple))

    (depends-on orange blue)
    (depends-on orange blue)
    (depends-on pink blue)
    (depends-on pink blue)
    (depends-on purple orange)
    (depends-on purple orange)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted brown)
      (inserted orange)
      (inserted pink)
      (inserted purple)
    )
  )
)
