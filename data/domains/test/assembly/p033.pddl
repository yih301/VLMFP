(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown gray orange pink purple
  )

  (:init
    (arm-empty)

    (not (is-upright blue))
    (not (is-upright brown))
    (is-upright gray)
    (not (is-upright orange))
    (is-upright pink)
    (not (is-upright purple))
    (not (inserted blue))
    (not (inserted brown))
    (inserted gray)
    (not (inserted orange))
    (not (inserted pink))
    (not (inserted purple))

    (depends-on blue orange)
    (depends-on blue orange)
    (depends-on pink orange)
    (depends-on pink orange)
    (depends-on purple blue)
    (depends-on purple blue)
    (depends-on brown orange)
    (depends-on brown orange)
    (depends-on gray purple)
    (depends-on gray purple)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted brown)
      (inserted gray)
      (inserted orange)
      (inserted pink)
      (inserted purple)
    )
  )
)
