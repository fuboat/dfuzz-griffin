select  
  subq_0.c1 as c0, 
  case when case when subq_0.c0 >=
-- 1329132133
 subq_0.c2 then nullif((select ttt from students3)
            ,
          (select ttt from students3)
            ) else nullif((select ttt from students3)
            ,
          (select ttt from students3)
            ) end
         <>
-- 707900973
 coalesce(case when (subq_0.c1 AND
-- 1192707556
 subq_0.c1) 
            or (EXISTS (
              select  
                  ref_6.student_id3 as c0
                from 
                  students as ref_6
                where subq_0.c1 is not NULL)) then null else null end
          ,
        null) then case when ((1<>1)) 
        and (EXISTS (
          select  
              ref_7.xxxxxxxx as c0, 
              subq_0.c1 as c1, 
              ref_7.xxxxxxxx as c2
            from 
              students3 as ref_7
            where ref_7.student_id4 is not NULL)) then subq_0.c1 else subq_0.c1 end
       else case when ((1<>1)) 
        and (EXISTS (
          select  
              ref_7.xxxxxxxx as c0, 
              subq_0.c1 as c1, 
              ref_7.xxxxxxxx as c2
            from 
              students3 as ref_7
            where ref_7.student_id4 is not NULL)) then subq_0.c1 else subq_0.c1 end
       end
     as c1, 
  coalesce(case when subq_0.c2 XOR
-- 1353436873
 subq_0.c0 then subq_0.c1 else subq_0.c1 end
      ,
    subq_0.c0) as c2
from 
  (select  
        ref_2.xxxxxxxx as c0, 
        ref_0.xxxxxxxx as c1, 
        ref_0.student_id4 as c2, 
        ref_3.student_id4 as c3
      from 
        students3 as ref_0
            right join students3 as ref_1
              left join students3 as ref_2
                  inner join students3 as ref_3
                  on (ref_2.ttt = ref_3.ttt )
                right join students3 as ref_4
                on (((ref_4.ttt &
-- 1585990364
 null) 
                      or ((1<>1))) 
                    or (ref_3.student_id4 ||
-- 151519934
 ref_4.ttt))
              on (ref_1.xxxxxxxx = ref_4.xxxxxxxx )
            on (ref_0.ttt !=
-- 1804289383
 ref_1.ttt)
          left join students3 as ref_5
          on (((1<>1)) 
              or (ref_4.xxxxxxxx |
-- 586235379
 ref_0.ttt))
      where VALUES
-- 1118520168
(
          ref_4.xxxxxxxx) LIKE
-- 1739000681
 ref_1.xxxxxxxx) as subq_0
where subq_0.c2 <=
-- 1402586708
 subq_0.c0