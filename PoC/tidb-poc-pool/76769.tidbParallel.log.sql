select  
  subq_0.c0 as c0, 
  subq_1.c1 as c1, 
  case when ((subq_0.c10 =
-- 376544687
 null) 
        and (EXISTS (
          select  
              ref_4.student_id2 as c0, 
              subq_0.c14 as c1, 
              ref_4.student_id as c2, 
              subq_0.c2 as c3, 
              subq_0.c10 as c4, 
              (select student_id4 from students3)
                 as c5
            from 
              students as ref_4
            where (subq_0.c9 >=
-- 1701169957
 subq_0.c5) 
              or ((select ttt from students3)
                   >
-- 393352512
 subq_0.c9)))) 
      or (subq_0.c0 %
-- 2115699927
 subq_0.c4) then case when EXISTS (
        select  
            ref_5.student_id2 as c0, 
            ref_5.student_id2 as c1, 
            subq_0.c5 as c2, 
            subq_0.c8 as c3, 
            subq_1.c0 as c4, 
            subq_0.c5 as c5, 
            subq_1.c1 as c6, 
            subq_0.c2 as c7, 
            subq_0.c15 as c8, 
            subq_1.c0 as c9, 
            subq_1.c1 as c10, 
            ref_5.student_id as c11, 
            subq_1.c0 as c12, 
            subq_1.c0 as c13, 
            subq_1.c0 as c14
          from 
            students as ref_5
          where subq_0.c15 !=
-- 348132501
 subq_0.c11) then subq_1.c1 else subq_1.c1 end
       else case when EXISTS (
        select  
            ref_5.student_id2 as c0, 
            ref_5.student_id2 as c1, 
            subq_0.c5 as c2, 
            subq_0.c8 as c3, 
            subq_1.c0 as c4, 
            subq_0.c5 as c5, 
            subq_1.c1 as c6, 
            subq_0.c2 as c7, 
            subq_0.c15 as c8, 
            subq_1.c0 as c9, 
            subq_1.c1 as c10, 
            ref_5.student_id as c11, 
            subq_1.c0 as c12, 
            subq_1.c0 as c13, 
            subq_1.c0 as c14
          from 
            students as ref_5
          where subq_0.c15 !=
-- 348132501
 subq_0.c11) then subq_1.c1 else subq_1.c1 end
       end
     as c2, 
  subq_1.c0 as c3, 
  subq_1.c0 as c4, 
  subq_0.c8 as c5, 
  subq_0.c15 as c6, 
  coalesce(subq_1.c1,
    subq_1.c1) as c7, 
  subq_0.c14 as c8, 
  case when (subq_0.c14 is not NULL) 
      and ((subq_0.c15 AND
-- 1870912643
 subq_0.c14) 
        or (subq_0.c14 MOD
-- 142611409
 subq_1.c1)) then subq_1.c1 else subq_1.c1 end
     as c9
from 
  (select  
          ref_0.xxxxxxxx as c0, 
          ref_0.ttt as c1, 
          ref_0.ttt as c2, 
          case when ref_0.xxxxxxxx %
-- 1395668112
 null then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
             as c3, 
          8 as c4, 
          ref_0.student_id4 as c5, 
          ref_0.ttt as c6, 
          ref_0.student_id4 as c7, 
          ref_0.student_id4 as c8, 
          ref_0.ttt as c9, 
          ref_0.ttt as c10, 
          ref_0.xxxxxxxx as c11, 
          ref_0.xxxxxxxx as c12, 
          44 as c13, 
          ref_0.student_id4 as c14, 
          ref_0.ttt as c15
        from 
          students3 as ref_0
        where ref_0.xxxxxxxx &&
-- 1630692812
 ref_0.xxxxxxxx) as subq_0
    right join (select  
          ref_1.ttt as c0, 
          ref_1.xxxxxxxx as c1
        from 
          students3 as ref_1
        where (ref_1.student_id4 |
-- 1518749253
 ref_1.xxxxxxxx) 
          and ((EXISTS (
              select  
                  ref_2.xxxxxxxx as c0, 
                  ref_2.ttt as c1
                from 
                  students3 as ref_2
                where (ref_2.ttt !=
-- 1072616468
 ref_1.ttt) 
                  and (ref_1.xxxxxxxx *
-- 185402260
 ref_2.xxxxxxxx))) 
            or (ref_1.student_id4 |
-- 1518749253
 ref_1.xxxxxxxx))) as subq_1
    on (EXISTS (
        select  
            subq_1.c1 as c0, 
            subq_0.c12 as c1, 
            subq_1.c0 as c2, 
            subq_1.c1 as c3, 
            subq_1.c0 as c4, 
            subq_1.c0 as c5
          from 
            students as ref_3
          where (select ttt from students3)
               <>
-- 17170620
 ref_3.student_id3))
where coalesce(VALUES
-- 1882417411
(
      subq_0.c11),
    subq_0.c15) <>
-- 1443911745
 (select xxxxxxxx from students3)
    