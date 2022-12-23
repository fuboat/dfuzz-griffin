select  
  nullif(subq_0.c0,
    subq_0.c0) as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2
from 
  (select  
        case when (ref_4.ttt <
-- 441190821
 ref_4.student_id4) 
            or (((((ref_4.xxxxxxxx &
-- 414930983
 38) 
                    and ((1=1))) 
                  and ((ref_4.ttt is not NULL) 
                    and (ref_2.student_id2 is not NULL))) 
                and (ref_1.xxxxxxxx &&
-- 1659510631
 ref_2.student_id3)) 
              and (null >
-- 328958449
 ref_0.student_id2)) then ref_1.xxxxxxxx else ref_1.xxxxxxxx end
           as c0
      from 
        students as ref_0
          right join students3 as ref_1
              left join students as ref_2
              on (EXISTS (
                  select  
                      ref_1.student_id4 as c0, 
                      ref_2.student_id3 as c1, 
                      ref_1.student_id4 as c2
                    from 
                      students as ref_3
                    where ref_1.student_id4 is not NULL))
            right join students3 as ref_4
            on (EXISTS (
                select  
                    ref_2.student_id as c0, 
                    ref_2.student_id as c1, 
                    (select xxxxxxxx from students3)
                       as c2, 
                    ref_2.student_id as c3, 
                    ref_5.student_id as c4, 
                    ref_5.student_id as c5, 
                    ref_4.ttt as c6, 
                    ref_1.xxxxxxxx as c7, 
                    ref_1.student_id4 as c8, 
                    ref_4.student_id4 as c9, 
                    ref_4.xxxxxxxx as c10
                  from 
                    students as ref_5
                  where ref_5.student_id3 is NULL))
          on (ref_1.xxxxxxxx >
-- 835787884
 ref_1.ttt)
      where case when (ref_0.student_id is NULL) 
            and ((ref_1.student_id4 is not NULL) 
              or ((1=1))) then ref_1.student_id4 else ref_1.student_id4 end
           is NULL) as subq_0
where (case when (1=1) then JSON_UNQUOTE
-- 1575095731
(
        subq_0.c0) else JSON_UNQUOTE
-- 1575095731
(
        subq_0.c0) end
       <
-- 1410151948
 subq_0.c0) 
  and (((1<>1)) 
    or (subq_0.c0 <
-- 614650272
 (select ttt from students3)
        ))