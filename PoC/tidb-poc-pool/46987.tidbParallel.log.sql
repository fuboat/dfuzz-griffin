WITH 
jennifer_0 AS (select  
    ref_3.student_id4 as c0, 
    (select student_id from students)
       as c1, 
    ref_6.ttt as c2, 
    ref_6.student_id4 as c3, 
    ref_3.xxxxxxxx as c4, 
    ref_5.student_id4 as c5, 
    case when (subq_0.c0 XOR
-- 1675518157
 (select ttt from students3)
            ) 
        or (ref_8.student_id4 MOD
-- 2016764524
 case when (1<>1) then ref_2.student_id3 else ref_2.student_id3 end
            ) then ref_3.xxxxxxxx else ref_3.xxxxxxxx end
       as c6
  from 
    students as ref_0
        inner join students3 as ref_1
          inner join students as ref_2
            right join students3 as ref_3
            on ((1<>1))
          on (ref_1.student_id4 = ref_3.student_id4 )
        on (ref_0.student_id = ref_3.student_id4 )
      inner join (select  
                ref_4.xxxxxxxx as c0, 
                ref_4.student_id4 as c1, 
                ref_4.xxxxxxxx as c2, 
                ref_4.ttt as c3
              from 
                students3 as ref_4
              where ref_4.xxxxxxxx |
-- 1965421244
 ref_4.ttt) as subq_0
          inner join students3 as ref_5
              right join students3 as ref_6
              on (ref_5.ttt is not NULL)
            inner join students3 as ref_7
            on ((ref_7.student_id4 *
-- 168002245
 ref_5.ttt) 
                or (((1=1)) 
                  or ((1<>1))))
          on ((ref_6.ttt XOR
-- 1353436873
 ref_6.student_id4) 
              or (subq_0.c2 %
-- 511702305
 subq_0.c3))
        inner join students3 as ref_8
          right join students3 as ref_9
          on (ref_8.ttt = ref_9.ttt )
        on ((ref_6.xxxxxxxx |
-- 1965421244
 ref_7.ttt) 
            and (ref_8.student_id4 &
-- 1780695788
 subq_0.c3))
      on (case when ref_9.ttt %
-- 1131176229
 ref_1.student_id4 then ref_7.ttt else ref_7.ttt end
             /
-- 971899228
 ref_3.student_id4)
  where ((select student_id4 from students3)
         XOR
-- 470591100
 ref_7.student_id4) 
    or (ref_5.xxxxxxxx %
-- 572660336
 ref_0.student_id2))
select  
    subq_1.c3 as c0, 
    subq_1.c0 as c1, 
    subq_1.c2 as c2, 
    coalesce(subq_2.c2,
      subq_2.c3) as c3
  from 
    (select  
            31 as c0, 
            ref_10.c4 as c1, 
            ref_10.c5 as c2, 
            ref_10.c3 as c3
          from 
            jennifer_0 as ref_10
          where ref_10.c0 MOD
-- 2016764524
 ref_10.c5) as subq_1
      right join (select  
            ref_11.student_id3 as c0, 
            (select student_id from students)
               as c1, 
            ref_11.student_id3 as c2, 
            ref_11.student_id as c3, 
            ref_11.student_id2 as c4, 
            ref_11.student_id2 as c5, 
            ref_11.student_id3 as c6, 
            ref_11.student_id2 as c7
          from 
            students as ref_11
          where (select ttt from students3)
               |
-- 1543324176
 null) as subq_2
      on (subq_2.c2 is NULL)
  where TRUNCATE
-- 934491586
(
      subq_2.c1,
      right
-- 1340179474
(
        case when null <
-- 1096689772
 subq_1.c1 then null else null end
          ,
        null)) OR
-- 1874799051
 case when subq_2.c2 is NULL then VALUES
-- 925357509
(
        subq_1.c0) else VALUES
-- 925357509
(
        subq_1.c0) end
      
