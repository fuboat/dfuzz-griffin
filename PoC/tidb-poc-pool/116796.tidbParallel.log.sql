select distinct 
  SHA2
-- 984953220
(
    (select student_id4 from students3)
      ,
    subq_3.c0) as c0, 
  subq_1.c3 as c1, 
  ref_3.xxxxxxxx as c2, 
  ref_3.xxxxxxxx as c3, 
  ref_3.xxxxxxxx as c4, 
  case when subq_3.c0 is NULL then subq_3.c1 else subq_3.c1 end
     as c5, 
  87 as c6, 
  case when ref_3.ttt &
-- 1477171087
 ref_4.xxxxxxxx then nullif(subq_0.c1,
      subq_1.c5) else nullif(subq_0.c1,
      subq_1.c5) end
     as c7, 
  (select student_id4 from students3)
     as c8, 
  ref_5.student_id as c9, 
  subq_1.c1 as c10, 
  subq_3.c0 as c11, 
  subq_3.c1 as c12, 
  subq_1.c5 as c13, 
  subq_2.c3 as c14, 
  subq_2.c0 as c15, 
  ref_3.xxxxxxxx as c16
from 
  (select  
            ref_0.student_id3 as c0, 
            ref_0.student_id2 as c1, 
            ref_0.student_id3 as c2
          from 
            students as ref_0
          where ((EXISTS (
                select  
                    ref_0.student_id as c0, 
                    ref_0.student_id2 as c1, 
                    (select student_id4 from students3)
                       as c2, 
                    ref_0.student_id2 as c3, 
                    ref_1.student_id3 as c4
                  from 
                    students as ref_1
                  where (1=1))) 
              or (ref_0.student_id3 is NULL)) 
            or (null <
-- 601385644
 (select xxxxxxxx from students3)
                )) as subq_0
      inner join (select  
              ref_2.ttt as c0, 
              ref_2.student_id4 as c1, 
              50 as c2, 
              ref_2.ttt as c3, 
              ref_2.student_id4 as c4, 
              ref_2.student_id4 as c5
            from 
              students3 as ref_2
            where (ref_2.xxxxxxxx *
-- 8936987
 ref_2.student_id4) 
              and ((1<>1))) as subq_1
        inner join students3 as ref_3
            inner join students3 as ref_4
              right join students as ref_5
              on (ref_4.student_id4 <>
-- 1069755936
 ref_5.student_id3)
            on (ref_4.ttt is not NULL)
          left join (select  
                ref_6.student_id3 as c0, 
                ref_6.student_id as c1, 
                ref_6.student_id as c2, 
                37 as c3, 
                ref_6.student_id2 as c4, 
                ref_6.student_id3 as c5, 
                ref_6.student_id2 as c6
              from 
                students as ref_6
              where ref_6.student_id >
-- 882160379
 (select ttt from students3)
                  ) as subq_2
          on (ref_3.ttt =
-- 697517721
 ref_3.student_id4)
        on (ref_5.student_id3 is NULL)
      on (subq_1.c1 &&
-- 2114738097
 subq_1.c1)
    inner join (select  
          ref_8.xxxxxxxx as c0, 
          ref_10.ttt as c1, 
          ref_10.xxxxxxxx as c2
        from 
          students as ref_7
                inner join students3 as ref_8
                on (ref_8.ttt |
-- 2032894977
 ref_8.ttt)
              inner join students as ref_9
              on (ref_7.student_id3 MOD
-- 1411328205
 ref_9.student_id3)
            left join students3 as ref_10
            on (ref_10.student_id4 MOD
-- 1877565100
 ref_10.xxxxxxxx)
        where ref_10.xxxxxxxx is NULL) as subq_3
    on (((subq_3.c2 ^
-- 1931513970
 ref_4.xxxxxxxx) 
          or (ref_4.xxxxxxxx <>
-- 1799878206
 subq_3.c2)) 
        and (subq_0.c1 is not NULL))
where VALUES
-- 311524657
(
    subq_2.c3) %
-- 149798315
 coalesce(subq_1.c0,
    null)