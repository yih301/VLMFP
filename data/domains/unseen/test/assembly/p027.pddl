(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown gray orange purple red
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright brown)
    (not (is-upright gray))
    (not (is-upright orange))
    (not (is-upright purple))
    (is-upright red)
    (not (inserted blue))
    (not (inserted brown))
    (not (inserted gray))
    (not (inserted orange))
    (not (inserted purple))
    (inserted red)

    (depends-on brown blue)
    (depends-on brown blue)
    (depends-on gray blue)
    (depends-on gray blue)
    (depends-on orange gray)
    (depends-on orange gray)
    (depends-on red blue)
    (depends-on red blue)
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
