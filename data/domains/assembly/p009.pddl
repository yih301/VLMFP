(define (problem assembly)
  (:domain assembly)

  (:objects
    blue orange pink purple
  )

  (:init
    (arm-empty)

    (not (is-upright blue))
    (is-upright orange)
    (is-upright pink)
    (not (is-upright purple))
    (not (inserted blue))
    (not (inserted orange))
    (inserted pink)
    (not (inserted purple))

    (depends-on purple orange)
    (depends-on purple orange)
    (depends-on pink blue)
    (depends-on pink blue)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted orange)
      (inserted pink)
      (inserted purple)
    )
  )
)
