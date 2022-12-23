select  
  case when null |
-- 1043376243
 REPEAT
-- 5923237
(
        INSTR
-- 914097874
(
          null,
          nullif(null,
            null)),
        OCT
-- 1948736763
(
          case when ((((1=1)) 
                  or ((select ttt from students3)
                       AND
-- 1915554257
 subq_1.c1)) 
                and (null OR
-- 460431190
 subq_0.c5)) 
              or (((((select xxxxxxxx from students3)
                         =
-- 1340756446
 null) 
                    or (subq_1.c3 &
-- 200600487
 subq_1.c1)) 
                  or (subq_0.c5 is NULL)) 
                and ((subq_0.c0 MOD
-- 484036461
 subq_1.c3) 
                  and ((select ttt from students3)
                       >
-- 71423537
 null))) then null else null end
            )) then subq_0.c2 else subq_0.c2 end
     as c0, 
  subq_0.c2 as c1, 
  subq_0.c0 as c2, 
  JSON_ARRAY
-- 212003296
(
    (select ttt from students3)
      ) as c3, 
  subq_0.c3 as c4
from 
  (select  
          ref_0.student_id as c0, 
          ref_0.student_id as c1, 
          ref_0.student_id as c2, 
          ref_0.student_id3 as c3, 
          ref_0.student_id3 as c4, 
          ref_0.student_id3 as c5
        from 
          students as ref_0
        where (1=1)) as subq_0
    right join (select  
          ref_1.student_id4 as c0, 
          ref_1.student_id4 as c1, 
          case when ref_1.ttt XOR
-- 1765097602
 ref_2.xxxxxxxx then ref_1.student_id4 else ref_1.student_id4 end
             as c2, 
          ref_1.xxxxxxxx as c3
        from 
          students3 as ref_1
            inner join students3 as ref_2
            on ((ref_1.student_id4 |
-- 1003518947
 ref_2.ttt) 
                or (ref_1.xxxxxxxx is not NULL))
        where EXISTS (
          select  
              ref_2.xxxxxxxx as c0, 
              ref_2.xxxxxxxx as c1, 
              ref_3.xxxxxxxx as c2, 
              ref_1.xxxxxxxx as c3, 
              ref_1.ttt as c4, 
              ref_2.xxxxxxxx as c5, 
              ref_3.student_id4 as c6
            from 
              students3 as ref_3
            where ref_3.ttt &
-- 648732992
 ref_3.xxxxxxxx)) as subq_1
    on (subq_0.c3 = subq_1.c0 )
where LAST_INSERT_ID
-- 735840146
(
    VALUES
-- 1928170170
(
      subq_1.c3)) ||
-- 867266229
 subq_0.c5