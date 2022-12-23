WITH 
jennifer_0 AS (select  
    ref_0.ttt as c0, 
    ref_0.xxxxxxxx as c1, 
    ref_0.ttt as c2, 
    ref_0.ttt as c3, 
    ref_0.student_id4 as c4
  from 
    students3 as ref_0
  where (ref_0.xxxxxxxx <>
-- 801621133
 ref_0.ttt) 
    and (ref_0.ttt /
-- 1643248721
 coalesce(null,
        ref_0.ttt))), 

jennifer_1 AS (select  
    (select ttt from students3)
       as c0, 
    case when (subq_0.c0 !=
-- 2083538309
 null) 
        or ((select ttt from students3)
             /
-- 632668863
 (select xxxxxxxx from students3)
            ) then ref_1.student_id3 else ref_1.student_id3 end
       as c1, 
    ref_1.student_id2 as c2, 
    subq_0.c1 as c3
  from 
    students as ref_1
      right join (select  
            ref_2.student_id as c0, 
            ref_3.student_id3 as c1
          from 
            students as ref_2
              inner join students as ref_3
              on ((select xxxxxxxx from students3)
                     LIKE
-- 1295807322
 ref_2.student_id3)
          where null XOR
-- 530664456
 null) as subq_0
      on (ref_1.student_id = subq_0.c0 )
  where ref_1.student_id ^
-- 1620950176
 (select ttt from students3)
      ), 

jennifer_2 AS (select  
    ref_4.student_id as c0, 
    ref_6.xxxxxxxx as c1, 
    (select ttt from students3)
       as c2, 
    ref_6.ttt as c3, 
    ref_5.student_id4 as c4, 
    coalesce(ref_4.student_id2,
      ref_4.student_id) as c5, 
    (select student_id3 from students)
       as c6, 
    VALUES
-- 1836565277
(
      ref_5.ttt) as c7
  from 
    students as ref_4
        right join students3 as ref_5
        on (ref_5.xxxxxxxx LIKE
-- 2043799827
 ref_5.xxxxxxxx)
      left join students3 as ref_6
      on (ref_4.student_id3 *
-- 591094320
 ref_6.ttt)
  where ref_5.student_id4 &
-- 120205633
 ref_5.ttt)
select  
    ref_7.c7 as c0, 
    case when null =
-- 1361589224
 ref_7.c7 then ref_7.c2 else ref_7.c2 end
       as c1, 
    ref_7.c5 as c2, 
    ref_7.c7 as c3
  from 
    jennifer_2 as ref_7
  where coalesce(ref_7.c6,
      ref_7.c7) >
-- 1488677146
 INET_ATON
-- 1629943063
(
      ref_7.c1)
