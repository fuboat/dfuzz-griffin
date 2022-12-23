select  
  ref_0.student_id3 as c0, 
  case when ref_5.ttt >
-- 581030215
 ref_3.xxxxxxxx then (select student_id2 from students)
       else (select student_id2 from students)
       end
     as c1, 
  (select student_id4 from students3)
     as c2, 
  ref_3.xxxxxxxx as c3
from 
  students as ref_0
        inner join students as ref_1
        on (ref_0.student_id3 >
-- 948534832
 ref_1.student_id2)
      inner join students3 as ref_2
              inner join students3 as ref_3
              on (ref_2.student_id4 = ref_3.student_id4 )
            inner join students as ref_4
            on ((ref_3.ttt <
-- 782433444
 ref_3.xxxxxxxx) 
                and ((1<>1)))
          left join students3 as ref_5
            left join students3 as ref_6
              left join students as ref_7
              on (ref_6.student_id4 = ref_7.student_id )
            on (EXISTS (
                select  
                    ref_8.student_id as c0, 
                    ref_5.student_id4 as c1, 
                    ref_7.student_id as c2, 
                    ref_7.student_id2 as c3, 
                    ref_8.student_id3 as c4, 
                    16 as c5, 
                    ref_6.ttt as c6, 
                    ref_5.ttt as c7
                  from 
                    students as ref_8
                  where (1<>1)))
          on (ref_4.student_id = ref_6.student_id4 )
        inner join (select  
              ref_9.xxxxxxxx as c0
            from 
              students3 as ref_9
            where ref_9.student_id4 ||
-- 1358499343
 ref_9.xxxxxxxx) as subq_0
        on ((1<>1))
      on ((ref_2.ttt !=
-- 693149220
 ref_6.xxxxxxxx) 
          and (ref_6.ttt ||
-- 419037682
 ref_6.student_id4))
    left join (select  
          case when EXISTS (
              select  
                  ref_13.student_id as c0, 
                  ref_13.student_id3 as c1
                from 
                  students as ref_13
                where null >
-- 1998586652
 (select xxxxxxxx from students3)
                    ) then ref_11.student_id else ref_11.student_id end
             as c0, 
          ref_12.student_id4 as c1, 
          ref_10.student_id3 as c2, 
          ref_10.student_id2 as c3
        from 
          students as ref_10
              inner join students as ref_11
              on (ref_10.student_id2 is not NULL)
            inner join students3 as ref_12
            on (ref_12.xxxxxxxx %
-- 1447050500
 ref_12.student_id4)
        where nullif(ref_12.xxxxxxxx,
            null) =
-- 1770086200
 ref_12.ttt) as subq_1
    on (ref_4.student_id = subq_1.c0 )
where ref_7.student_id2 LIKE
-- 1099722045
 VALUES
-- 2028091955
(
    ref_6.xxxxxxxx)