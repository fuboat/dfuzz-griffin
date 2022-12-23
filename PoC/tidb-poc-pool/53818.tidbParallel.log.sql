select  
  case when null <
-- 245553303
 case when (1<>1) then case when (((subq_0.c1 is NULL) 
                and ((select ttt from students3)
                     <>
-- 738919447
 subq_0.c1)) 
              or (subq_0.c4 >=
-- 985119375
 subq_0.c5)) 
            or ((null /
-- 1494041167
 null) 
              or ((subq_0.c2 is not NULL) 
                and (null MOD
-- 1353968635
 (select ttt from students3)
                    ))) then null else null end
           else case when (((subq_0.c1 is NULL) 
                and ((select ttt from students3)
                     <>
-- 738919447
 subq_0.c1)) 
              or (subq_0.c4 >=
-- 985119375
 subq_0.c5)) 
            or ((null /
-- 1494041167
 null) 
              or ((subq_0.c2 is not NULL) 
                and (null MOD
-- 1353968635
 (select ttt from students3)
                    ))) then null else null end
           end
         then subq_0.c2 else subq_0.c2 end
     as c0
from 
  (select  
        ref_3.student_id as c0, 
        ref_4.student_id3 as c1, 
        ref_3.student_id as c2, 
        ref_3.student_id2 as c3, 
        case when ref_2.student_id2 is NULL then ref_4.student_id2 else ref_4.student_id2 end
           as c4, 
        ref_3.student_id3 as c5
      from 
        students3 as ref_0
            right join students as ref_1
              left join students as ref_2
              on (ref_1.student_id3 = ref_2.student_id )
            on ((1=1))
          inner join students as ref_3
            right join students as ref_4
            on (((((select xxxxxxxx from students3)
                         AND
-- 314760620
 2) 
                    and (((select xxxxxxxx from students3)
                           MOD
-- 2137798942
 ref_3.student_id) 
                      or (ref_3.student_id2 LIKE
-- 1145336947
 (select xxxxxxxx from students3)
                          ))) 
                  or (((select student_id from students)
                         is NULL) 
                    and ((((select xxxxxxxx from students3)
                             MOD
-- 1353968635
 (select ttt from students3)
                            ) 
                        or (null |
-- 646806931
 ref_4.student_id3)) 
                      or (null &
-- 1408492692
 null)))) 
                and ((select xxxxxxxx from students3)
                     |
-- 672009206
 null))
          on (ref_2.student_id3 is NULL)
      where EXISTS (
        select  
            (select xxxxxxxx from students3)
               as c0, 
            ref_1.student_id3 as c1
          from 
            students3 as ref_5
                inner join students3 as ref_6
                  right join students3 as ref_7
                  on ((1=1))
                on (((ref_0.ttt &
-- 1408492692
 null) 
                      or (ref_7.ttt >
-- 795959058
 10)) 
                    or (ref_1.student_id2 /
-- 1118791958
 ref_7.xxxxxxxx))
              inner join students as ref_8
                right join students as ref_9
                on (ref_0.ttt AND
-- 142611409
 ref_2.student_id2)
              on (ref_5.student_id4 = ref_8.student_id )
          where ref_6.xxxxxxxx MOD
-- 1353968635
 ref_5.ttt)) as subq_0
where null *
-- 1117830110
 case when subq_0.c4 /
-- 2067598095
 coalesce((select ttt from students3)
          ,
        JSON_DEPTH
-- 1740903352
(
          subq_0.c3)) then nullif(nullif(null,
        case when 30 XOR
-- 68822516
 subq_0.c5 then case when subq_0.c4 >=
-- 1226064959
 null then (select ttt from students3)
               else (select ttt from students3)
               end
             else case when subq_0.c4 >=
-- 1226064959
 null then (select ttt from students3)
               else (select ttt from students3)
               end
             end
          ),
      nullif(null,
        VALUES
-- 603283738
(
          subq_0.c4))) else nullif(nullif(null,
        case when 30 XOR
-- 68822516
 subq_0.c5 then case when subq_0.c4 >=
-- 1226064959
 null then (select ttt from students3)
               else (select ttt from students3)
               end
             else case when subq_0.c4 >=
-- 1226064959
 null then (select ttt from students3)
               else (select ttt from students3)
               end
             end
          ),
      nullif(null,
        VALUES
-- 603283738
(
          subq_0.c4))) end
    