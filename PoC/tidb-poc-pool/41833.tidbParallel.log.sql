select  
  ref_1.student_id4 as c0, 
  case when ref_8.student_id2 is not NULL then ref_6.student_id4 else ref_6.student_id4 end
     as c1
from 
  students3 as ref_0
      right join students3 as ref_1
            inner join students3 as ref_2
              inner join students as ref_3
                inner join students as ref_4
                on (null %
-- 1644693634
 null)
              on ((((1=1)) 
                    and (ref_2.xxxxxxxx is NULL)) 
                  or (ref_3.student_id <=
-- 1217343095
 ref_2.ttt))
            on ((1=1))
          inner join students3 as ref_5
          on (ref_2.ttt %
-- 2065051334
 ref_5.ttt)
        right join students3 as ref_6
              inner join students as ref_7
                left join students as ref_8
                on ((null |
-- 1940451370
 null) 
                    and ((select ttt from students3)
                         <=
-- 148477592
 (select xxxxxxxx from students3)
                        ))
              on (EXISTS (
                  select  
                      ref_9.student_id as c0, 
                      ref_8.student_id3 as c1
                    from 
                      students as ref_9
                    where (1<>1)))
            inner join students as ref_10
            on (ref_7.student_id = ref_10.student_id )
          inner join (select  
                ref_11.student_id4 as c0, 
                ref_11.xxxxxxxx as c1, 
                ref_11.ttt as c2, 
                ref_11.ttt as c3, 
                ref_11.student_id4 as c4, 
                ref_11.ttt as c5, 
                ref_11.xxxxxxxx as c6, 
                ref_11.ttt as c7, 
                ref_11.student_id4 as c8
              from 
                students3 as ref_11
              where ref_11.ttt >=
-- 596465195
 ref_11.xxxxxxxx) as subq_0
          on ((((subq_0.c6 LIKE
-- 214403805
 ref_6.student_id4) 
                  or ((1=1))) 
                and (ref_8.student_id2 *
-- 948435492
 ref_6.xxxxxxxx)) 
              or (null <
-- 1489665487
 subq_0.c3))
        on ((1<>1))
      on (((1=1)) 
          or (ref_4.student_id2 is not NULL))
    right join (select  
          ref_12.student_id2 as c0
        from 
          students as ref_12
        where null >
-- 627154520
 null) as subq_1
    on (ref_0.student_id4 |
-- 243464950
 (select ttt from students3)
          )
where (ref_0.ttt LIKE
-- 249390406
 VALUES
-- 2054445448
(
      ref_6.xxxxxxxx)) 
  or (ref_10.student_id3 is NULL)