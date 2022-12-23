select  
  case when ref_1.student_id <
-- 1820388464
 ref_9.xxxxxxxx then ref_6.xxxxxxxx else ref_6.xxxxxxxx end
     as c0, 
  ref_1.student_id2 as c1, 
  subq_0.c0 as c2, 
  ref_1.student_id2 as c3, 
  16 as c4, 
  ref_2.student_id as c5, 
  ref_0.ttt as c6, 
  nullif(ref_4.student_id2,
    ref_7.student_id2) as c7, 
  (select student_id2 from students)
     as c8, 
  ref_11.student_id3 as c9, 
  case when case when (ref_9.ttt <>
-- 1501252996
 ref_10.student_id3) 
          and (ref_6.xxxxxxxx <>
-- 1057418418
 ref_0.ttt) then ref_13.xxxxxxxx else ref_13.xxxxxxxx end
         ^
-- 371653516
 ref_9.xxxxxxxx then ref_10.student_id3 else ref_10.student_id3 end
     as c10, 
  ref_10.student_id2 as c11, 
  ref_0.ttt as c12, 
  ref_10.student_id as c13, 
  ref_4.student_id2 as c14, 
  ref_12.student_id2 as c15, 
  ref_12.student_id as c16, 
  ref_7.student_id2 as c17, 
  ref_8.student_id3 as c18, 
  (select ttt from students3)
     as c19, 
  ref_9.student_id4 as c20, 
  ref_0.student_id4 as c21
from 
  students3 as ref_0
          left join students as ref_1
          on (ref_0.ttt >
-- 700108581
 ref_0.xxxxxxxx)
        inner join students as ref_2
          left join (select  
                ref_3.student_id as c0, 
                ref_3.student_id2 as c1
              from 
                students as ref_3
              where null <=
-- 705178736
 (select xxxxxxxx from students3)
                  ) as subq_0
          on (null *
-- 1631518149
 (select xxxxxxxx from students3)
                )
        on (ref_0.ttt LIKE
-- 860516127
 ref_0.xxxxxxxx)
      inner join students as ref_4
        inner join students as ref_5
        on ((((select ttt from students3)
                   *
-- 1120048829
 (select ttt from students3)
                  ) 
              and (((select ttt from students3)
                     LIKE
-- 1812282134
 ref_5.student_id) 
                and (ref_4.student_id is NULL))) 
            and (ref_4.student_id is NULL))
      on (ref_1.student_id = ref_5.student_id )
    left join students3 as ref_6
      right join students as ref_7
            inner join students as ref_8
              inner join students3 as ref_9
                right join students as ref_10
                on ((ref_9.xxxxxxxx /
-- 352118606
 (select student_id from students)
                        ) 
                    and ((((1<>1)) 
                        or ((1=1))) 
                      or (ref_9.xxxxxxxx ||
-- 672032919
 ref_10.student_id3)))
              on (ref_8.student_id2 = ref_9.student_id4 )
            on (ref_9.ttt *
-- 1631518149
 ref_9.xxxxxxxx)
          inner join students as ref_11
          on ((select xxxxxxxx from students3)
                 %
-- 572660336
 ref_7.student_id2)
        inner join students as ref_12
          left join students3 as ref_13
          on ((1<>1))
        on (ref_12.student_id &
-- 1411549676
 ref_9.xxxxxxxx)
      on (ref_6.ttt = ref_9.ttt )
    on (ref_8.student_id <
-- 1172755590
 ref_13.ttt)
where ref_5.student_id <
-- 1172755590
 VALUES
-- 336428585
(
    ref_8.student_id2)