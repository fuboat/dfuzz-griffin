select  
  24 as c0
from 
  students3 as ref_0
            right join students3 as ref_1
              right join students3 as ref_2
              on (ref_2.xxxxxxxx %
-- 1191428862
 ref_1.ttt)
            on (ref_0.xxxxxxxx = ref_1.xxxxxxxx )
          inner join (select  
                ref_4.student_id2 as c0, 
                ref_3.ttt as c1
              from 
                students3 as ref_3
                  left join students as ref_4
                  on (ref_4.student_id3 <=
-- 1056116847
 ref_3.ttt)
              where ref_3.xxxxxxxx is not NULL) as subq_0
          on (ref_0.xxxxxxxx XOR
-- 608720933
 ref_2.ttt)
        left join (select  
              ref_6.student_id2 as c0, 
              ref_6.student_id3 as c1, 
              ref_5.student_id as c2, 
              ref_6.student_id2 as c3, 
              ref_5.student_id2 as c4, 
              ref_6.student_id2 as c5, 
              ref_6.student_id3 as c6, 
              ref_5.student_id2 as c7, 
              ref_6.student_id as c8, 
              ref_5.student_id3 as c9, 
              ref_6.student_id as c10
            from 
              students as ref_5
                left join students as ref_6
                on (ref_5.student_id OR
-- 1062399683
 (select ttt from students3)
                      )
            where null /
-- 1311824334
 (select ttt from students3)
                ) as subq_1
        on (subq_1.c3 &&
-- 717868312
 ref_0.xxxxxxxx)
      left join students3 as ref_7
        inner join (select  
              ref_8.student_id4 as c0
            from 
              students3 as ref_8
            where (1=1)) as subq_2
        on (EXISTS (
            select  
                subq_2.c0 as c0
              from 
                students3 as ref_9
              where (1<>1)))
      on (ref_2.xxxxxxxx AND
-- 639464588
 ref_0.xxxxxxxx)
    inner join (select  
          ref_10.ttt as c0, 
          ref_10.xxxxxxxx as c1, 
          ref_10.ttt as c2
        from 
          students3 as ref_10
        where (ref_10.ttt <=
-- 1398104335
 ref_10.ttt) 
          and (ref_10.student_id4 <
-- 143772480
 ref_10.xxxxxxxx)) as subq_3
    on (subq_0.c1 XOR
-- 313097107
 VALUES
-- 1493143456
(
          ref_2.student_id4))
where EXISTS (
  select  
      IS_IPV4_MAPPED
-- 1566943619
(
        ref_1.ttt) as c0, 
      subq_4.c0 as c1, 
      ref_13.student_id4 as c2, 
      ref_7.ttt as c3, 
      subq_3.c1 as c4, 
      subq_4.c0 as c5, 
      ref_13.ttt as c6, 
      subq_0.c1 as c7, 
      ref_12.ttt as c8, 
      subq_2.c0 as c9
    from 
      students as ref_11
          left join students3 as ref_12
          on ((1<>1))
        left join students3 as ref_13
          inner join (select  
                ref_0.student_id4 as c0
              from 
                students as ref_14
              where EXISTS (
                select  
                    subq_1.c7 as c0, 
                    subq_1.c10 as c1, 
                    subq_0.c0 as c2, 
                    ref_7.xxxxxxxx as c3, 
                    ref_7.xxxxxxxx as c4
                  from 
                    students as ref_15
                  where ((select ttt from students3)
                         =
-- 647336451
 ref_0.xxxxxxxx) 
                    and ((ref_7.ttt =
-- 576897007
 subq_1.c7) 
                      or (subq_3.c2 |
-- 2103995154
 ref_7.ttt)))) as subq_4
          on (ref_0.ttt is not NULL)
        on (ref_11.student_id = subq_4.c0 )
    where (subq_3.c0 %
-- 1379931497
 ref_2.ttt) 
      and (subq_3.c1 ||
-- 1711345075
 null))