(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown gray orange purple red
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (not (is-upright brown))
    (is-upright gray)
    (is-upright orange)
    (not (is-upright purple))
    (is-upright red)
    (not (inserted blue))
    (not (inserted brown))
    (inserted gray)
    (not (inserted orange))
    (not (inserted purple))
    (not (inserted red))

    (depends-on blue orange)
    (depends-on blue orange)
    (depends-on brown orange)
    (depends-on brown orange)
    (depends-on gray orange)
    (depends-on gray orange)
    (depends-on orange purple)
    (depends-on orange purple)
    (depends-on purple red)
    (depends-on purple red)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted brown)
      (inserted gray)
      (inserted orange)
      (inserted purple)
      (inserted red)
    )
  )
)
