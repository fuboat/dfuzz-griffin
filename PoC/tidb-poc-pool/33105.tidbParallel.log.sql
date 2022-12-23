select  
  case when null %
-- 2084420925
 subq_0.c7 then subq_0.c3 else subq_0.c3 end
     as c0, 
  case when EXISTS (
      select  
          (select student_id3 from students)
             as c0, 
          (select xxxxxxxx from students3)
             as c1, 
          ref_7.student_id3 as c2, 
          37 as c3, 
          (select student_id from students)
             as c4
        from 
          students as ref_2
              inner join students3 as ref_3
              on (subq_0.c4 OR
-- 1010528946
 ref_3.ttt)
            right join students3 as ref_4
                left join students3 as ref_5
                  inner join students3 as ref_6
                  on ((1=1))
                on (ref_4.ttt =
-- 1823089412
 ref_6.ttt)
              inner join students as ref_7
              on (12 <>
-- 1662739668
 subq_0.c2)
            on (ref_2.student_id3 = ref_7.student_id )
        where EXISTS (
          select  
              ref_6.student_id4 as c0, 
              ref_5.ttt as c1, 
              ref_4.ttt as c2, 
              ref_8.ttt as c3, 
              ref_2.student_id3 as c4, 
              subq_0.c6 as c5
            from 
              students3 as ref_8
            where ref_8.ttt *
-- 160051528
 null)) then 77 else 77 end
     as c1, 
  subq_0.c0 as c2, 
  71 as c3, 
  subq_0.c8 as c4
from 
  (select  
        coalesce(ref_1.student_id,
          ref_0.student_id3) as c0, 
        ref_0.student_id3 as c1, 
        ref_1.student_id as c2, 
        ref_1.student_id2 as c3, 
        ref_1.student_id as c4, 
        ref_0.student_id3 as c5, 
        ref_1.student_id2 as c6, 
        ref_1.student_id as c7, 
        CONCAT
-- 1756098480
(
          ref_0.student_id,
          ref_0.student_id2) as c8
      from 
        students as ref_0
          right join students as ref_1
          on (((select xxxxxxxx from students3)
                   AND
-- 828388027
 (select xxxxxxxx from students3)
                  ) 
              or (null =
-- 1823089412
 (select ttt from students3)
                  ))
      where null *
-- 2142757034
 ref_1.student_id) as subq_0
where (subq_0.c4 OR
-- 1281830857
 case when subq_0.c3 is not NULL then case when null ^
-- 1388391521
 34 then null else null end
         else case when null ^
-- 1388391521
 34 then null else null end
         end
      ) 
  and (case when subq_0.c7 |
-- 1047372231
 MINUTE
-- 1784051571
(
          null) then nullif(null,
        (select ttt from students3)
          ) else nullif(null,
        (select ttt from students3)
          ) end
       >
-- 1046741222
 case when (subq_0.c1 is not NULL) 
        or (EXISTS (
          select  
              subq_0.c6 as c0, 
              subq_0.c4 as c1, 
              subq_0.c6 as c2, 
              subq_0.c3 as c3, 
              ref_10.xxxxxxxx as c4, 
              subq_0.c7 as c5, 
              ref_10.ttt as c6, 
              ref_10.ttt as c7, 
              ref_10.ttt as c8, 
              subq_0.c8 as c9, 
              (select xxxxxxxx from students3)
                 as c10, 
              ref_10.student_id4 as c11, 
              ref_10.ttt as c12, 
              subq_0.c0 as c13, 
              ref_10.xxxxxxxx as c14, 
              ref_10.student_id4 as c15, 
              subq_0.c0 as c16
            from 
              students3 as ref_10
            where ref_10.ttt /
-- 1244316437
 ref_10.xxxxxxxx)) then VALUES
-- 925357509
(
        subq_0.c7) else VALUES
-- 925357509
(
        subq_0.c7) end
      )