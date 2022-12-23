select  
  ref_5.student_id3 as c0, 
  case when subq_1.c0 *
-- 1015532009
 subq_1.c3 then subq_1.c0 else subq_1.c0 end
     as c1, 
  ref_3.ttt as c2, 
  ref_6.ttt as c3, 
  ref_1.student_id2 as c4
from 
  (select  
              ref_0.ttt as c0, 
              (select student_id from students)
                 as c1, 
              ref_0.xxxxxxxx as c2, 
              ref_0.xxxxxxxx as c3, 
              ref_0.xxxxxxxx as c4, 
              ref_0.student_id4 as c5, 
              ref_0.xxxxxxxx as c6, 
              ref_0.student_id4 as c7, 
              ref_0.student_id4 as c8, 
              ref_0.xxxxxxxx as c9, 
              44 as c10
            from 
              students3 as ref_0
            where ((ref_0.student_id4 OR
-- 94509689
 ref_0.student_id4) 
                or ((ref_0.xxxxxxxx XOR
-- 1546274890
 ref_0.student_id4) 
                  and (ref_0.ttt AND
-- 1222609302
 ref_0.student_id4))) 
              or ((((1<>1)) 
                  and (ref_0.xxxxxxxx is NULL)) 
                and (((ref_0.xxxxxxxx =
-- 1993184210
 ref_0.student_id4) 
                    or (ref_0.ttt LIKE
-- 1501533450
 ref_0.xxxxxxxx)) 
                  or ((ref_0.ttt %
-- 1340521365
 ref_0.xxxxxxxx) 
                    or ((ref_0.ttt is NULL) 
                      and ((1<>1))))))) as subq_0
        inner join students as ref_1
        on (subq_0.c0 &
-- 428667105
 subq_0.c3)
      left join students as ref_2
      on (((subq_0.c0 %
-- 1014773873
 ref_2.student_id3) 
            or (subq_0.c0 ||
-- 450624808
 subq_0.c9)) 
          or ((subq_0.c5 /
-- 529214945
 ref_2.student_id3) 
            or (subq_0.c2 >
-- 48081041
 subq_0.c3)))
    left join students3 as ref_3
      inner join (select  
                ref_4.ttt as c0, 
                ref_4.ttt as c1, 
                ref_4.ttt as c2, 
                ref_4.xxxxxxxx as c3
              from 
                students3 as ref_4
              where ref_4.xxxxxxxx AND
-- 547462078
 ref_4.student_id4) as subq_1
          left join students as ref_5
          on (ref_5.student_id2 ^
-- 830053655
 subq_1.c2)
        inner join students3 as ref_6
        on (subq_1.c1 = ref_6.ttt )
      on (ref_6.xxxxxxxx <
-- 2011134716
 subq_1.c2)
    on ((((ref_6.xxxxxxxx &&
-- 1727967862
 39) 
            and (((subq_1.c1 OR
-- 660056565
 subq_0.c0) 
                and ((ref_5.student_id2 is NULL) 
                  and (subq_1.c1 <=
-- 376814809
 ref_1.student_id))) 
              and (subq_1.c0 MOD
-- 407545848
 subq_0.c0))) 
          and (ref_6.student_id4 is not NULL)) 
        or (VALUES
-- 1969825970
(
            ref_3.xxxxxxxx) &
-- 2007772309
 subq_1.c3))
where EXISTS (
  select  
      ref_1.student_id as c0
    from 
      (select  
            subq_1.c2 as c0, 
            ref_5.student_id2 as c1
          from 
            students3 as ref_7
          where EXISTS (
            select  
                ref_5.student_id as c0
              from 
                students as ref_8
              where ((subq_0.c9 |
-- 566211289
 subq_1.c2) 
                  or ((ref_8.student_id2 <=
-- 564101444
 ref_7.xxxxxxxx) 
                    or ((1=1)))) 
                or (subq_1.c1 ^
-- 1870988342
 ref_6.xxxxxxxx))) as subq_2
    where ref_1.student_id2 %
-- 1296602871
 ref_3.ttt)