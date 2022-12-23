select  
  mod
-- 1126260595
(
    ref_0.ttt,
    ref_0.ttt) as c0, 
  LOG
-- 2076334055
(
    (select ttt from students3)
      ,
    ref_0.student_id4) as c1, 
  case when ref_0.ttt <>
-- 937370163
 subq_0.c0 then case when (1=1) then subq_0.c0 else subq_0.c0 end
       else case when (1=1) then subq_0.c0 else subq_0.c0 end
       end
     as c2, 
  ref_0.student_id4 as c3, 
  nullif(subq_0.c0,
    subq_1.c0) as c4, 
  case when (select xxxxxxxx from students3)
         %
-- 1632621729
 ref_0.xxxxxxxx then subq_0.c0 else subq_0.c0 end
     as c5, 
  subq_1.c0 as c6, 
  ref_0.xxxxxxxx as c7, 
  ref_1.student_id2 as c8, 
  ref_1.student_id2 as c9, 
  subq_1.c0 as c10, 
  case when ref_0.ttt /
-- 1244316437
 (select student_id from students)
         then subq_1.c0 else subq_1.c0 end
     as c11, 
  ref_1.student_id3 as c12, 
  subq_0.c0 as c13, 
  ref_1.student_id2 as c14, 
  ref_0.student_id4 as c15, 
  subq_0.c0 as c16, 
  subq_0.c0 as c17, 
  30 as c18
from 
  students3 as ref_0
        right join students as ref_1
        on (ref_0.student_id4 = ref_1.student_id )
      inner join (select  
            ref_2.student_id3 as c0
          from 
            students as ref_2
              left join students as ref_3
              on ((1=1))
          where 95 <>
-- 638422090
 (select xxxxxxxx from students3)
              ) as subq_0
      on (ref_1.student_id3 is NULL)
    inner join (select  
          ref_4.student_id2 as c0
        from 
          students as ref_4
            left join students3 as ref_5
              inner join students as ref_6
              on (ref_6.student_id2 <=
-- 559412924
 ref_5.xxxxxxxx)
            on (ref_5.ttt AND
-- 1750003033
 ref_5.xxxxxxxx)
        where ref_5.ttt AND
-- 1750003033
 ref_5.xxxxxxxx) as subq_1
    on ((54 is not NULL) 
        or ((((ref_1.student_id >=
-- 1277849958
 ref_0.xxxxxxxx) 
              or ((ref_0.xxxxxxxx <>
-- 1856669179
 ref_1.student_id) 
                and (ref_0.xxxxxxxx %
-- 1827336327
 (select student_id from students)
                    ))) 
            and ((ref_1.student_id3 is NULL) 
              and (((((1<>1)) 
                    or (null ^
-- 394633074
 ref_0.ttt)) 
                  and (ref_0.ttt /
-- 1244316437
 subq_0.c0)) 
                and (ref_0.ttt &
-- 1998898814
 subq_0.c0)))) 
          and (ref_0.ttt *
-- 1373226340
 ref_0.xxxxxxxx)))
where case when VALUES
-- 893920964
(
        ref_0.xxxxxxxx) MOD
-- 1516266761
 coalesce(subq_0.c0,
        ref_0.student_id4) then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
     OR
-- 1788014412
 case when (EXISTS (
        select  
            ref_0.ttt as c0, 
            ref_1.student_id as c1, 
            ref_7.student_id4 as c2, 
            (select student_id4 from students3)
               as c3, 
            subq_1.c0 as c4, 
            ref_1.student_id as c5, 
            ref_7.ttt as c6, 
            ref_7.ttt as c7, 
            ref_7.xxxxxxxx as c8, 
            ref_1.student_id3 as c9, 
            ref_7.ttt as c10, 
            ref_1.student_id as c11, 
            subq_0.c0 as c12, 
            subq_1.c0 as c13
          from 
            students3 as ref_7
          where (1=1))) 
      or (ref_0.ttt |
-- 1291554098
 ref_0.ttt) then ref_0.ttt else ref_0.ttt end
    