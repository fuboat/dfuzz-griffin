select  
  ref_9.student_id2 as c0, 
  coalesce(ref_10.xxxxxxxx,
    ref_10.xxxxxxxx) as c1, 
  ref_3.student_id as c2, 
  ref_6.ttt as c3, 
  ref_4.ttt as c4, 
  case when (1<>1) then ref_10.student_id4 else ref_10.student_id4 end
     as c5, 
  ref_6.student_id4 as c6, 
  subq_1.c0 as c7, 
  ref_4.ttt as c8
from 
  (select  
          ref_0.student_id3 as c0, 
          ref_1.student_id as c1, 
          ref_0.student_id2 as c2, 
          ref_1.student_id3 as c3
        from 
          students as ref_0
            left join students as ref_1
            on ((ref_1.student_id =
-- 393352512
 (select ttt from students3)
                    ) 
                and (ref_0.student_id >
-- 1882322541
 (select ttt from students3)
                    ))
        where (1=1)) as subq_0
    left join students3 as ref_2
            right join students as ref_3
            on (ref_2.xxxxxxxx &
-- 376358898
 ref_2.xxxxxxxx)
          left join students3 as ref_4
            inner join students as ref_5
              inner join students3 as ref_6
                left join students as ref_7
                on (ref_7.student_id3 is not NULL)
              on ((1=1))
            on (ref_4.student_id4 = ref_6.student_id4 )
          on (ref_2.xxxxxxxx <
-- 423873964
 ref_4.xxxxxxxx)
        right join students as ref_8
        on (ref_4.ttt ^
-- 344323580
 ref_2.ttt)
      left join students as ref_9
        inner join students3 as ref_10
          left join (select  
                ref_11.ttt as c0
              from 
                students3 as ref_11
              where ref_11.xxxxxxxx <>
-- 600819363
 ref_11.ttt) as subq_1
          on ((ref_10.xxxxxxxx *
-- 556202568
 subq_1.c0) 
              or ((1=1)))
        on (ref_9.student_id = ref_10.student_id4 )
      on (ref_6.xxxxxxxx &
-- 376358898
 ref_6.xxxxxxxx)
    on (subq_0.c2 = ref_2.student_id4 )
where case when (null %
-- 807869899
 ref_10.xxxxxxxx) 
      or (((1=1)) 
        and (ref_10.ttt XOR
-- 41733544
 ref_8.student_id)) then VALUES
-- 439322915
(
      ref_10.ttt) else VALUES
-- 439322915
(
      ref_10.ttt) end
     !=
-- 585429566
 ref_4.student_id4