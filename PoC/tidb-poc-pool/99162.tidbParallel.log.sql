select  
  subq_0.c0 as c0, 
  (select student_id from students)
     as c1, 
  subq_1.c0 as c2, 
  case when ((EXISTS (
          select  
              subq_1.c0 as c0
            from 
              students3 as ref_4
                left join students3 as ref_5
                on (ref_4.ttt /
-- 1960709859
 ref_4.ttt)
            where (ref_4.ttt <
-- 496987743
 subq_1.c1) 
              and (ref_5.ttt !=
-- 596516649
 ref_5.xxxxxxxx))) 
        or ((subq_1.c0 is not NULL) 
          and (null %
-- 1827336327
 subq_1.c0))) 
      or (subq_0.c0 ^
-- 1983614030
 RAND
-- 362795150
(
          subq_1.c0)) then subq_0.c0 else subq_0.c0 end
     as c3, 
  61 as c4, 
  subq_0.c0 as c5, 
  subq_1.c0 as c6, 
  case when case when subq_0.c0 <
-- 1820388464
 null then case when (((select ttt from students3)
                   &
-- 1548233367
 subq_1.c0) 
              or ((select ttt from students3)
                   MOD
-- 1450956042
 null)) 
            and (67 <=
-- 188213258
 subq_1.c0) then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           else case when (((select ttt from students3)
                   &
-- 1548233367
 subq_1.c0) 
              or ((select ttt from students3)
                   MOD
-- 1450956042
 null)) 
            and (67 <=
-- 188213258
 subq_1.c0) then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           end
         OR
-- 1745790417
 (select student_id4 from students3)
         then subq_1.c1 else subq_1.c1 end
     as c7, 
  (select student_id from students)
     as c8, 
  subq_1.c0 as c9, 
  subq_1.c1 as c10, 
  subq_1.c0 as c11, 
  subq_1.c0 as c12, 
  subq_0.c0 as c13, 
  subq_1.c0 as c14, 
  subq_0.c0 as c15, 
  subq_1.c0 as c16, 
  subq_0.c0 as c17, 
  subq_1.c0 as c18, 
  nullif(subq_0.c0,
    subq_1.c1) as c19, 
  subq_0.c0 as c20, 
  subq_1.c1 as c21, 
  subq_1.c0 as c22, 
  subq_0.c0 as c23, 
  subq_1.c0 as c24
from 
  (select distinct 
          ref_1.student_id4 as c0
        from 
          students as ref_0
            inner join students3 as ref_1
            on (ref_0.student_id2 = ref_1.student_id4 )
        where (1<>1)) as subq_0
    left join (select  
          ref_2.student_id as c0, 
          (select student_id2 from students)
             as c1
        from 
          students as ref_2
            left join students3 as ref_3
            on (((1<>1)) 
                or ((1<>1)))
        where ((1=1)) 
          and (ref_2.student_id &
-- 1264095060
 ref_3.xxxxxxxx)) as subq_1
    on ((1<>1))
where (subq_1.c1 %
-- 749241873
 nullif((select xxxxxxxx from students3)
        ,
      least
-- 1217966036
(
        (select student_id from students)
          ,
        VALUES
-- 1675439379
(
          subq_1.c1)))) 
  and (RIGHT
-- 306980108
(
      subq_1.c1,
      (select xxxxxxxx from students3)
        ) LIKE
-- 1329202900
 (select student_id4 from students3)
      )