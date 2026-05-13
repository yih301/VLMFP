Example Scenario: 
From the images we can observe that: 
Initially:
- There are 7 blocks.
- The blue block is upright; it is not inserted.
- The brown block is upright; it is not inserted.
- The orange block is upright; it is inserted.
- The purple block is upright; it is not inserted.
- The yellow block is not upright; it is not inserted.
- The pink nail is upright; it is inserted.
- The red nail is upright; it is not inserted.

- The blue block depends on orange block and purple block.
- The brown block depends on blue block and yellow block.
- The yellow block depends on orange block and purple block.
- The pink nail depends on brown block.
- The red nail depends on orange block.

Your goal is to achieve the following configuration:
- All objects are at their goal positions.

Example Plan:
```pddl
;pink nail is inserted but the blocks it depends on is not inserted yet, so need to unstack it
(unstack pink)
;put down pink nail first to stack other blocks first
(putdown pink)
;select purple to stack becasue blue and yellow all depends on purple
(pickup purple)
;insert purple to stack it
(insert purple)
;select yellow to stack becasue brown depends on yellow
(pickup yellow)
;since yellow is not upright, reorient it first
(reorient_to_upright yellow)
;insert yellow to stack it
(insert yellow)
;select blue to stack becasue brown depends on blue
(pickup blue)
;insert blue to stack it
(insert blue)
;select brown to stack becasue pink depends on brown
(pickup brown)
;insert brown to stack it
(insert brown)
;select red to stack
(pickup red)
;insert red to stack it
(insert red)
;select pink to stack
(pickup pink)
;insert pink to stack it
(insert pink)
```