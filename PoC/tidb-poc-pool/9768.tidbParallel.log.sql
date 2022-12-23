select  
  subq_1.c6 as c0, 
  subq_1.c0 as c1, 
  subq_0.c0 as c2, 
  case when ((case when subq_0.c0 is not NULL then (select ttt from students3)
               else (select ttt from students3)
               end
             ||
-- 579159539
 ref_2.student_id2) 
        and (subq_1.c1 is NULL)) 
      or (case when ref_2.student_id2 %
-- 1920083750
 null then null else null end
           <>
-- 1204070909
 IS_IPV4_MAPPED
-- 1856416100
(
          null)) then subq_0.c0 else subq_0.c0 end
     as c3
from 
  (select  
          ref_1.student_id as c0
        from 
          students as ref_0
            left join students as ref_1
            on ((ref_0.student_id is NULL) 
                and (null OR
-- 58974267
 null))
        where null MOD
-- 1053479870
 58) as subq_0
    left join students as ref_2
      inner join (select  
            ref_3.student_id2 as c0, 
            ref_3.student_id as c1, 
            ref_3.student_id2 as c2, 
            ref_3.student_id as c3, 
            ref_3.student_id3 as c4, 
            ref_3.student_id as c5, 
            ref_3.student_id as c6, 
            ref_3.student_id2 as c7, 
            ref_3.student_id3 as c8
          from 
            students as ref_3
          where (1<>1)) as subq_1
      on (((select ttt from students3)
               LIKE
-- 1715695020
 ref_2.student_id2) 
          and (((ref_2.student_id is NULL) 
              and (null |
-- 211583049
 (select xxxxxxxx from students3)
                  )) 
            and ((select xxxxxxxx from students3)
                 <>
-- 226510302
 subq_1.c2)))
    on (((null *
-- 898955126
 ref_2.student_id) 
          and (ref_2.student_id3 is not NULL)) 
        and ((select student_id from students)
             >
-- 37100227
 case when (select xxxxxxxx from students3)
                 <=
-- 648774058
 (select ttt from students3)
                 then null else null end
            ))
where null XOR
-- 1348408099
 case when (VALUES
-- 988566858
(
          subq_1.c7) *
-- 1137363926
 case when ref_2.student_id is not NULL then subq_1.c0 else subq_1.c0 end
          ) 
      or ((1<>1)) then case when subq_1.c0 LIKE
-- 1897561770
 coalesce(null,
          (select ttt from students3)
            ) then case when 60 !=
-- 962672025
 (select xxxxxxxx from students3)
             then CHAR
-- 177037159
(
          nullif((select ttt from students3)
              ,
            (select ttt from students3)
              )) else CHAR
-- 177037159
(
          nullif((select ttt from students3)
              ,
            (select ttt from students3)
              )) end
         else case when 60 !=
-- 962672025
 (select xxxxxxxx from students3)
             then CHAR
-- 177037159
(
          nullif((select ttt from students3)
              ,
            (select ttt from students3)
              )) else CHAR
-- 177037159
(
          nullif((select ttt from students3)
              ,
            (select ttt from students3)
              )) end
         end
       else case when subq_1.c0 LIKE
-- 1897561770
 coalesce(null,
          (select ttt from students3)
            ) then case when 60 !=
-- 962672025
 (select xxxxxxxx from students3)
             then CHAR
-- 177037159
(
          nullif((select ttt from students3)
              ,
            (select ttt from students3)
              )) else CHAR
-- 177037159
(
          nullif((select ttt from students3)
              ,
            (select ttt from students3)
              )) end
         else case when 60 !=
-- 962672025
 (select xxxxxxxx from students3)
             then CHAR
-- 177037159
(
          nullif((select ttt from students3)
              ,
            (select ttt from students3)
              )) else CHAR
-- 177037159
(
          nullif((select ttt from students3)
              ,
            (select ttt from students3)
              )) end
         end
       end
    