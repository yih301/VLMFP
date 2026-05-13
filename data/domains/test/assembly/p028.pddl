(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown orange purple
  )

  (:init
    (arm-empty)

    (not (is-upright blue))
    (is-upright brown)
    (not (is-upright orange))
    (not (is-upright purple))
    (not (inserted blue))
    (inserted brown)
    (not (inserted orange))
    (not (inserted purple))

    (depends-on brown blue)
    (depends-on brown blue)
    (depends-on purple orange)
    (depends-on purple orange)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted brown)
      (inserted orange)
      (inserted purple)
    )
  )
)
