select  
  ref_3.student_id2 as c0, 
  ref_10.student_id3 as c1, 
  ref_9.ttt as c2, 
  ref_5.student_id as c3, 
  coalesce(ref_7.student_id2,
    ref_3.student_id3) as c4, 
  ref_0.student_id3 as c5, 
  ref_3.student_id3 as c6, 
  ref_1.student_id2 as c7
from 
  students as ref_0
          left join students as ref_1
              inner join students as ref_2
              on (ref_2.student_id is NULL)
            left join students as ref_3
                inner join students as ref_4
                on (ref_3.student_id2 = ref_4.student_id )
              left join students as ref_5
              on (null <
-- 1906669942
 null)
            on (ref_1.student_id2 XOR
-- 2045156839
 (select xxxxxxxx from students3)
                  )
          on (ref_3.student_id is not NULL)
        inner join students3 as ref_6
        on (ref_6.ttt <>
-- 908604521
 (select student_id from students)
              )
      left join students as ref_7
          right join students as ref_8
          on (null XOR
-- 1396097512
 null)
        left join students3 as ref_9
          right join students as ref_10
          on (ref_9.student_id4 = ref_10.student_id )
        on (ref_7.student_id <
-- 2143491591
 ref_9.xxxxxxxx)
      on (ref_9.ttt >=
-- 371616080
 ref_6.ttt)
    left join (select  
          ref_11.ttt as c0, 
          ref_11.ttt as c1, 
          ref_11.xxxxxxxx as c2, 
          ref_11.student_id4 as c3, 
          ref_11.ttt as c4, 
          ref_11.ttt as c5, 
          case when (1<>1) then ref_11.ttt else ref_11.ttt end
             as c6, 
          ref_11.student_id4 as c7
        from 
          students3 as ref_11
        where (1<>1)) as subq_0
    on (ref_10.student_id3 /
-- 1522396126
 39)
where coalesce(ref_6.xxxxxxxx,
    ref_9.xxxxxxxx) LIKE
-- 301275405
 VALUES
-- 1947356959
(
    ref_9.ttt)