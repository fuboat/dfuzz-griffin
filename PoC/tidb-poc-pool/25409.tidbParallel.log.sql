select  
  subq_0.c2 as c0, 
  subq_0.c4 as c1, 
  subq_0.c4 as c2, 
  subq_0.c4 as c3, 
  subq_0.c0 as c4, 
  subq_0.c3 as c5, 
  subq_0.c1 as c6, 
  subq_0.c2 as c7, 
  subq_0.c0 as c8, 
  subq_0.c3 as c9, 
  subq_0.c4 as c10, 
  subq_0.c1 as c11, 
  CHARACTER_LENGTH
-- 1600206898
(
    FIND_IN_SET
-- 217852623
(
      null,
      subq_0.c4)) as c12, 
  case when case when ((((1<>1)) 
              or ((1<>1))) 
            and ((subq_0.c2 >=
-- 213801961
 null) 
              and (null =
-- 1823089412
 subq_0.c0))) 
          or (((select xxxxxxxx from students3)
                 >=
-- 255789528
 null) 
            and ((select ttt from students3)
                 >
-- 2006811972
 (select xxxxxxxx from students3)
                )) then subq_0.c4 else subq_0.c4 end
         is not NULL then subq_0.c1 else subq_0.c1 end
     as c13, 
  subq_0.c0 as c14, 
  subq_0.c3 as c15, 
  subq_0.c3 as c16, 
  subq_0.c4 as c17
from 
  (select  
        ref_6.student_id3 as c0, 
        ref_0.student_id4 as c1, 
        ref_8.student_id3 as c2, 
        ref_8.student_id as c3, 
        ref_1.student_id2 as c4
      from 
        students3 as ref_0
            right join students as ref_1
              inner join students as ref_2
                  inner join students3 as ref_3
                  on (ref_3.xxxxxxxx XOR
-- 2045826607
 ref_3.xxxxxxxx)
                left join students as ref_4
                on (EXISTS (
                    select  
                        ref_4.student_id as c0
                      from 
                        students3 as ref_5
                      where (select student_id from students)
                           &&
-- 270744729
 ref_5.xxxxxxxx))
              on (ref_2.student_id2 is NULL)
            on (ref_4.student_id2 OR
-- 1874799051
 (select xxxxxxxx from students3)
                  )
          left join students as ref_6
                left join students as ref_7
                on ((1<>1))
              inner join students as ref_8
              on (ref_8.student_id2 &
-- 1889947178
 ref_8.student_id3)
            inner join students3 as ref_9
            on ((ref_9.ttt ^
-- 394633074
 ref_9.xxxxxxxx) 
                or ((ref_9.ttt is NULL) 
                  or ((ref_7.student_id is not NULL) 
                    and (ref_9.xxxxxxxx XOR
-- 471990783
 ref_9.ttt))))
          on (ref_4.student_id = ref_9.student_id4 )
      where ref_9.ttt <>
-- 2113903881
 VALUES
-- 420544861
(
          ref_3.xxxxxxxx)) as subq_0
where ((select xxxxxxxx from students3)
       MOD
-- 1184214677
 null) 
  or (coalesce(case when null MOD
-- 847228023
 (select ttt from students3)
             then null else null end
        ,
      VALUES
-- 336428585
(
        subq_0.c4)) <=
-- 1034949299
 subq_0.c1)