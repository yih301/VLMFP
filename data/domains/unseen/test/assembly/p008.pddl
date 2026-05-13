(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown gray orange red
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright brown)
    (is-upright gray)
    (is-upright orange)
    (is-upright red)
    (not (inserted blue))
    (inserted brown)
    (inserted gray)
    (inserted orange)
    (inserted red)

    (depends-on red gray)
    (depends-on red gray)
    (depends-on blue orange)
    (depends-on blue orange)
    (depends-on brown orange)
    (depends-on brown orange)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted brown)
      (inserted gray)
      (inserted orange)
      (inserted red)
    )
  )
)
