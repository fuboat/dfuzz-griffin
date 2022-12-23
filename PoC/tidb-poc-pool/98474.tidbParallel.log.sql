select  
  subq_1.c1 as c0, 
  subq_1.c0 as c1, 
  subq_1.c1 as c2, 
  case when subq_1.c0 MOD
-- 1060880415
 (select xxxxxxxx from students3)
         then subq_0.c0 else subq_0.c0 end
     as c3
from 
  (select  
          ref_0.student_id4 as c0
        from 
          students3 as ref_0
              left join students as ref_1
              on (((ref_0.student_id4 <
-- 1166437571
 ref_0.xxxxxxxx) 
                    or ((ref_0.ttt ^
-- 401867083
 ref_0.xxxxxxxx) 
                      and (ref_1.student_id <
-- 409843790
 ref_1.student_id3))) 
                  or (ref_0.ttt OR
-- 1571011345
 ref_0.ttt))
            left join students3 as ref_2
            on (ref_2.xxxxxxxx %
-- 1231626736
 ref_1.student_id)
        where ref_2.ttt is not NULL) as subq_0
    left join (select  
          ref_4.student_id as c0, 
          ref_5.student_id3 as c1
        from 
          students3 as ref_3
            right join students as ref_4
              inner join students as ref_5
              on ((1=1))
            on (ref_3.ttt *
-- 286285603
 ref_4.student_id2)
        where (ref_5.student_id3 is NULL) 
          or (((((ref_5.student_id2 is not NULL) 
                  and (ref_5.student_id3 is NULL)) 
                or (ref_5.student_id3 <=
-- 326332290
 ref_5.student_id)) 
              and ((1<>1))) 
            or (EXISTS (
              select  
                  ref_6.student_id3 as c0
                from 
                  students as ref_6
                where ((1=1)) 
                  or (ref_3.xxxxxxxx <>
-- 828986799
 ref_4.student_id3))))) as subq_1
    on ((1=1))
where case when null &&
-- 815457972
 case when subq_1.c1 >=
-- 1829552860
 (select ttt from students3)
             then (select student_id from students)
           else (select student_id from students)
           end
         then nullif(coalesce(null,
        case when (1<>1) then case when (1=1) then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             else case when (1=1) then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             end
          ),
      coalesce(null,
        coalesce((select xxxxxxxx from students3)
            ,
          null))) else nullif(coalesce(null,
        case when (1<>1) then case when (1=1) then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             else case when (1=1) then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             end
          ),
      coalesce(null,
        coalesce((select xxxxxxxx from students3)
            ,
          null))) end
     <>
-- 562801717
 case when case when ((select student_id4 from students3)
               is NULL) 
          and (subq_1.c1 %
-- 1507682268
 (select xxxxxxxx from students3)
              ) then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         *
-- 1536815109
 nullif((select xxxxxxxx from students3)
          ,
        VALUES
-- 1413870262
(
          subq_0.c0)) then case when ((subq_1.c1 &&
-- 968847342
 subq_1.c0) 
          and ((select ttt from students3)
               >=
-- 162336853
 (select xxxxxxxx from students3)
              )) 
        and (subq_0.c0 is not NULL) then JSON_KEYS
-- 471571980
(
        case when subq_1.c0 is NULL then nullif((select xxxxxxxx from students3)
              ,
            null) else nullif((select xxxxxxxx from students3)
              ,
            null) end
          ,
        subq_1.c1) else JSON_KEYS
-- 471571980
(
        case when subq_1.c0 is NULL then nullif((select xxxxxxxx from students3)
              ,
            null) else nullif((select xxxxxxxx from students3)
              ,
            null) end
          ,
        subq_1.c1) end
       else case when ((subq_1.c1 &&
-- 968847342
 subq_1.c0) 
          and ((select ttt from students3)
               >=
-- 162336853
 (select xxxxxxxx from students3)
              )) 
        and (subq_0.c0 is not NULL) then JSON_KEYS
-- 471571980
(
        case when subq_1.c0 is NULL then nullif((select xxxxxxxx from students3)
              ,
            null) else nullif((select xxxxxxxx from students3)
              ,
            null) end
          ,
        subq_1.c1) else JSON_KEYS
-- 471571980
(
        case when subq_1.c0 is NULL then nullif((select xxxxxxxx from students3)
              ,
            null) else nullif((select xxxxxxxx from students3)
              ,
            null) end
          ,
        subq_1.c1) end
       end
    