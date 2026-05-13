(define (problem assembly)
  (:domain assembly)

  (:objects
    brown gray orange purple red yellow
  )

  (:init
    (arm-empty)

    (is-upright brown)
    (not (is-upright gray))
    (is-upright orange)
    (is-upright purple)
    (not (is-upright red))
    (is-upright yellow)
    (not (inserted brown))
    (not (inserted gray))
    (inserted orange)
    (not (inserted purple))
    (not (inserted red))
    (not (inserted yellow))

    (depends-on purple gray)
    (depends-on purple gray)
    (depends-on red gray)
    (depends-on red gray)
    (depends-on yellow gray)
    (depends-on yellow gray)
    (depends-on orange brown)
    (depends-on orange brown)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted brown)
      (inserted gray)
      (inserted orange)
      (inserted purple)
      (inserted red)
      (inserted yellow)
    )
  )
)
