select  
  subq_0.c1 as c0, 
  nullif(subq_0.c1,
    subq_0.c1) as c1, 
  subq_0.c1 as c2, 
  case when (case when (select xxxxxxxx from students3)
               >=
-- 256640967
 null then (select ttt from students3)
             else (select ttt from students3)
             end
           AND
-- 1152247220
 subq_0.c1) 
      or ((((1=1)) 
          and (null /
-- 1153661748
 (select ttt from students3)
              )) 
        and (EXISTS (
          select  
              ref_7.student_id3 as c0
            from 
              students3 as ref_6
                inner join students as ref_7
                on (ref_6.student_id4 = ref_7.student_id )
            where EXISTS (
              select  
                  ref_6.xxxxxxxx as c0, 
                  ref_6.xxxxxxxx as c1, 
                  ref_8.student_id4 as c2
                from 
                  students3 as ref_8
                where ref_6.ttt is not NULL)))) then subq_0.c1 else subq_0.c1 end
     as c3
from 
  (select  
        ref_2.student_id4 as c0, 
        ref_4.student_id as c1
      from 
        students as ref_0
          inner join students as ref_1
              right join students3 as ref_2
                inner join students as ref_3
                on (ref_2.ttt AND
-- 137793100
 ref_2.ttt)
              on (((1<>1)) 
                  and (ref_3.student_id2 |
-- 1853715932
 ref_2.xxxxxxxx))
            left join students as ref_4
              left join students3 as ref_5
              on ((ref_5.ttt ^
-- 2045156839
 ref_5.ttt) 
                  or (((ref_4.student_id3 LIKE
-- 389569690
 ref_5.student_id4) 
                      and (ref_5.xxxxxxxx is NULL)) 
                    or ((ref_5.ttt is not NULL) 
                      or (ref_4.student_id2 OR
-- 1388540384
 ref_4.student_id))))
            on (ref_2.ttt XOR
-- 1129656473
 null)
          on ((((select student_id2 from students)
                     is NULL) 
                or (ref_5.xxxxxxxx &
-- 1788623936
 ref_2.xxxxxxxx)) 
              and ((1<>1)))
      where ref_1.student_id is not NULL) as subq_0
where subq_0.c0 /
-- 439515583
 RIGHT
-- 2032114880
(
    (select ttt from students3)
      ,
    VALUES
-- 2074278023
(
      subq_0.c0))