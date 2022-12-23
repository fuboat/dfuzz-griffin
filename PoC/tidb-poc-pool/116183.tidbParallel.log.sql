select  
  subq_0.c5 as c0
from 
  (select  
          ref_2.xxxxxxxx as c0, 
          ref_1.ttt as c1, 
          ref_1.ttt as c2, 
          ref_1.ttt as c3, 
          ref_1.xxxxxxxx as c4, 
          ref_1.student_id4 as c5, 
          ref_1.ttt as c6, 
          69 as c7
        from 
          students as ref_0
            left join students3 as ref_1
              right join students3 as ref_2
              on (ref_1.xxxxxxxx AND
-- 1680539980
 ref_2.xxxxxxxx)
            on (ref_0.student_id2 = ref_1.student_id4 )
        where ref_2.student_id4 ||
-- 797947200
 63) as subq_0
    inner join students3 as ref_3
          inner join students3 as ref_4
          on (ref_4.ttt /
-- 960264862
 ref_4.ttt)
        inner join students as ref_5
          inner join students as ref_6
          on (ref_6.student_id3 is not NULL)
        on ((ref_5.student_id3 is NULL) 
            and ((1<>1)))
      inner join (select  
              ref_7.student_id as c0, 
              ref_7.student_id3 as c1, 
              ref_7.student_id as c2, 
              ref_7.student_id as c3
            from 
              students as ref_7
            where null <
-- 347996079
 null) as subq_1
        inner join students3 as ref_8
        on ((ref_8.ttt ^
-- 1285222965
 ref_8.ttt) 
            or (subq_1.c0 is NULL))
      on (ref_3.xxxxxxxx ^
-- 802435694
 ref_3.ttt)
    on (VALUES
-- 357825421
(
          subq_0.c0) >
-- 775924333
 subq_0.c1)
where ((ref_8.ttt *
-- 1424098174
 subq_1.c1) 
    and (EXISTS (
      select  
          ref_12.student_id2 as c0, 
          ref_4.xxxxxxxx as c1, 
          ref_10.student_id as c2, 
          ref_9.student_id2 as c3, 
          ref_9.student_id3 as c4, 
          ref_13.student_id2 as c5
        from 
          students as ref_9
              right join students as ref_10
              on (ref_9.student_id3 = ref_10.student_id )
            inner join students as ref_11
                inner join students as ref_12
                on ((1=1))
              left join students as ref_13
              on (ref_12.student_id3 = ref_13.student_id )
            on ((subq_0.c7 OR
-- 1670472774
 ref_5.student_id2) 
                and ((ref_13.student_id2 is NULL) 
                  or ((1=1))))
        where (subq_0.c2 &&
-- 908654820
 null) 
          and (subq_0.c5 <>
-- 396048570
 (select student_id from students)
              )))) 
  or ((ref_4.student_id4 >
-- 74616918
 ref_5.student_id) 
    or (subq_0.c6 <
-- 1846671947
 ref_3.ttt))