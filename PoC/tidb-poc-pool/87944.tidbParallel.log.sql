select  
  subq_1.c15 as c0, 
  ref_6.student_id as c1, 
  ref_8.student_id2 as c2, 
  case when (1<>1) then ref_7.student_id4 else ref_7.student_id4 end
     as c3, 
  ref_4.student_id as c4, 
  case when subq_0.c2 MOD
-- 1586903190
 ref_5.xxxxxxxx then ROUND
-- 1280982766
(
      subq_2.c0,
      ref_5.ttt) else ROUND
-- 1280982766
(
      subq_2.c0,
      ref_5.ttt) end
     as c5, 
  ref_6.student_id3 as c6, 
  left
-- 1864272763
(
    ref_7.ttt,
    ref_3.ttt) as c7, 
  ref_5.student_id4 as c8, 
  subq_1.c3 as c9, 
  subq_0.c0 as c10, 
  subq_2.c0 as c11, 
  ref_4.student_id2 as c12, 
  ref_4.student_id2 as c13, 
  ref_5.student_id4 as c14, 
  repeat
-- 1781507959
(
    ref_5.ttt,
    ref_7.xxxxxxxx) as c15, 
  ref_5.ttt as c16, 
  ref_8.student_id3 as c17, 
  subq_1.c3 as c18, 
  ref_4.student_id2 as c19, 
  subq_2.c0 as c20, 
  ref_5.student_id4 as c21, 
  subq_2.c0 as c22, 
  ref_5.ttt as c23
from 
  (select  
              ref_0.xxxxxxxx as c0, 
              ref_0.student_id4 as c1, 
              ref_0.ttt as c2
            from 
              students3 as ref_0
                left join students as ref_1
                on ((1=1))
            where EXISTS (
              select  
                  ref_1.student_id3 as c0, 
                  ref_0.ttt as c1, 
                  ref_1.student_id2 as c2, 
                  ref_0.student_id4 as c3, 
                  ref_0.xxxxxxxx as c4, 
                  ref_0.student_id4 as c5, 
                  (select student_id from students)
                     as c6, 
                  ref_1.student_id3 as c7, 
                  ref_0.ttt as c8, 
                  (select xxxxxxxx from students3)
                     as c9, 
                  ref_2.student_id3 as c10, 
                  ref_2.student_id as c11
                from 
                  students as ref_2
                where (1<>1))) as subq_0
        left join students3 as ref_3
          left join students as ref_4
              left join students3 as ref_5
                left join students as ref_6
                on (ref_6.student_id3 &&
-- 2114738097
 ref_6.student_id)
              on ((ref_4.student_id3 AND
-- 430253414
 null) 
                  or ((ref_5.ttt *
-- 1409959708
 ref_4.student_id3) 
                    or (ref_5.ttt AND
-- 1671294892
 ref_5.ttt)))
            inner join students3 as ref_7
              right join students as ref_8
              on (((1<>1)) 
                  or (ref_8.student_id2 is NULL))
            on (ref_7.student_id4 LIKE
-- 1329202900
 ref_6.student_id3)
          on (ref_3.xxxxxxxx <>
-- 1823089412
 (select ttt from students3)
                )
        on (((null &&
-- 1194953865
 ref_5.xxxxxxxx) 
              and (ref_3.student_id4 is not NULL)) 
            and ((1=1)))
      inner join (select  
            ref_10.student_id as c0, 
            ref_9.student_id3 as c1, 
            ref_9.student_id2 as c2, 
            ref_10.student_id2 as c3, 
            ref_10.student_id2 as c4, 
            ref_9.student_id3 as c5, 
            ref_10.student_id2 as c6, 
            ref_9.student_id as c7, 
            ref_10.student_id2 as c8, 
            ref_9.student_id2 as c9, 
            ref_10.student_id3 as c10, 
            ref_10.student_id as c11, 
            ref_10.student_id2 as c12, 
            ref_9.student_id2 as c13, 
            ref_10.student_id as c14, 
            ref_9.student_id2 as c15, 
            ref_9.student_id2 as c16, 
            91 as c17
          from 
            students as ref_9
              right join students as ref_10
              on (ref_9.student_id2 = ref_10.student_id )
          where ((1=1)) 
            and ((1=1))) as subq_1
      on (ref_3.ttt !=
-- 1804289383
 ref_7.ttt)
    inner join (select  
          ref_12.ttt as c0
        from 
          students3 as ref_11
              left join students3 as ref_12
              on (ref_11.ttt = ref_12.ttt )
            left join students as ref_13
            on (ref_12.ttt ||
-- 74552805
 ref_12.ttt)
        where (EXISTS (
            select  
                ref_13.student_id as c0
              from 
                students as ref_14
              where (select student_id2 from students)
                   is not NULL)) 
          or (ref_12.xxxxxxxx <>
-- 1469262009
 ref_12.student_id4)) as subq_2
    on (ref_5.ttt = subq_2.c0 )
where (ref_7.ttt =
-- 774044599
 84) 
  or (VALUES
-- 588965557
(
      subq_0.c1) LIKE
-- 1543755629
 ref_7.xxxxxxxx)