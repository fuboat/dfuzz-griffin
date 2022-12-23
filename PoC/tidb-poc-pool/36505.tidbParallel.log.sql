select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  (select student_id2 from students)
     as c2, 
  20 as c3, 
  subq_0.c0 as c4, 
  (select ttt from students3)
     as c5, 
  subq_0.c0 as c6
from 
  (select  
        case when (ref_5.student_id3 is not NULL) 
            or (ref_2.ttt <=
-- 1590881004
 ref_2.xxxxxxxx) then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           as c0
      from 
        students as ref_0
            inner join students3 as ref_1
              inner join students3 as ref_2
              on (ref_1.ttt = ref_2.ttt )
            on (ref_1.xxxxxxxx !=
-- 1565893966
 ref_2.xxxxxxxx)
          left join students as ref_3
            right join students3 as ref_4
              inner join students as ref_5
                inner join students3 as ref_6
                on ((ref_6.xxxxxxxx MOD
-- 1927205566
 ref_6.xxxxxxxx) 
                    or (ref_6.student_id4 ^
-- 1865463985
 ref_5.student_id3))
              on ((ref_6.student_id4 <=
-- 1939400846
 ref_6.ttt) 
                  and (ref_4.ttt is NULL))
            on (ref_4.xxxxxxxx MOD
-- 1481562295
 32)
          on (ref_0.student_id = ref_4.student_id4 )
      where (ref_1.ttt >=
-- 307070360
 ref_4.student_id4) 
        and (ref_6.xxxxxxxx *
-- 1371866799
 ref_6.student_id4)) as subq_0
where (case when (select ttt from students3)
           %
-- 1533532977
 subq_0.c0 then case when subq_0.c0 <
-- 44344048
 subq_0.c0 then (select student_id from students)
           else (select student_id from students)
           end
         else case when subq_0.c0 <
-- 44344048
 subq_0.c0 then (select student_id from students)
           else (select student_id from students)
           end
         end
       |
-- 1924092345
 case when (1<>1) then case when null !=
-- 2064026761
 (select student_id4 from students3)
             then case when (1=1) then VALUES
-- 1979405934
(
            subq_0.c0) else VALUES
-- 1979405934
(
            subq_0.c0) end
           else case when (1=1) then VALUES
-- 1979405934
(
            subq_0.c0) else VALUES
-- 1979405934
(
            subq_0.c0) end
           end
         else case when null !=
-- 2064026761
 (select student_id4 from students3)
             then case when (1=1) then VALUES
-- 1979405934
(
            subq_0.c0) else VALUES
-- 1979405934
(
            subq_0.c0) end
           else case when (1=1) then VALUES
-- 1979405934
(
            subq_0.c0) else VALUES
-- 1979405934
(
            subq_0.c0) end
           end
         end
      ) 
  and (null LIKE
-- 1295807322
 case when ((select ttt from students3)
             /
-- 2030071351
 coalesce((select ttt from students3)
              ,
            null)) 
        and (((select student_id from students)
               !=
-- 2023896073
 subq_0.c0) 
          or ((select student_id from students)
               <
-- 429798218
 subq_0.c0)) then case when ((select student_id from students)
               %
-- 934215677
 (select ttt from students3)
              ) 
          and ((1<>1)) then case when ((select student_id4 from students3)
                 !=
-- 2023896073
 subq_0.c0) 
            or (null >=
-- 307070360
 (select student_id4 from students3)
                ) then (select ttt from students3)
             else (select ttt from students3)
             end
           else case when ((select student_id4 from students3)
                 !=
-- 2023896073
 subq_0.c0) 
            or (null >=
-- 307070360
 (select student_id4 from students3)
                ) then (select ttt from students3)
             else (select ttt from students3)
             end
           end
         else case when ((select student_id from students)
               %
-- 934215677
 (select ttt from students3)
              ) 
          and ((1<>1)) then case when ((select student_id4 from students3)
                 !=
-- 2023896073
 subq_0.c0) 
            or (null >=
-- 307070360
 (select student_id4 from students3)
                ) then (select ttt from students3)
             else (select ttt from students3)
             end
           else case when ((select student_id4 from students3)
                 !=
-- 2023896073
 subq_0.c0) 
            or (null >=
-- 307070360
 (select student_id4 from students3)
                ) then (select ttt from students3)
             else (select ttt from students3)
             end
           end
         end
      )