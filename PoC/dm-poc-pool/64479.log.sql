WITH 
jennifer_0 AS (select  
    subq_0.c4 as c0, 
    subq_0.c5 as c1, 
    subq_0.c6 as c2, 
    subq_0.c8 as c3, 
    REPLICATE
-- 1121053499
(
      cast(LEN
-- 973298730
(
        cast(subq_0.c3 as DOUBLE)) as DOUBLE),
      cast(subq_0.c3 as DOUBLE)) as c4, 
    subq_0.c1 as c5, 
    subq_0.c0 as c6, 
    subq_0.c6 as c7, 
    cast(coalesce(subq_0.c4,
      subq_0.c6) as TEXT) as c8, 
    subq_0.c4 as c9
  from 
    (select  
          ref_0.student_id2 as c0, 
          ref_0.student_id2 as c1, 
          ref_0.student_id as c2, 
          cast(coalesce(ref_0.student_id,
            ref_0.student_id) as DOUBLE) as c3, 
          ref_0.student_id2 as c4, 
          52 as c5, 
          ref_0.student_id2 as c6, 
          case when (((ref_0.student_id >=
-- 1825680229
 ref_0.student_id) 
                  and (ref_0.student_id2 is NULL)) 
                and (EXISTS (
                  select  
                      ref_0.student_id2 as c0, 
                      ref_0.student_id as c1, 
                      ref_1.student_id as c2, 
                      ref_1.student_id as c3, 
                      ref_1.student_id as c4, 
                      ref_1.student_id as c5
                    from 
                      students as ref_1
                    where EXISTS (
                      select  
                          ref_1.student_id2 as c0, 
                          ref_2.student_id2 as c1, 
                          ref_1.student_id2 as c2, 
                          ref_1.student_id2 as c3, 
                          ref_0.student_id2 as c4, 
                          ref_2.student_id as c5
                        from 
                          students as ref_2
                        where ref_1.student_id <
-- 1354205010
 ref_0.student_id)))) 
              and (EXISTS (
                select  
                    ref_3.student_id as c0, 
                    ref_3.student_id2 as c1, 
                    ref_3.student_id2 as c2, 
                    ref_0.student_id2 as c3, 
                    ref_0.student_id as c4, 
                    75 as c5, 
                    15 as c6, 
                    73 as c7, 
                    ref_0.student_id2 as c8
                  from 
                    students as ref_3
                  where (select student_id from students)
                       LIKE
-- 604209675
 ref_3.student_id)) then ref_0.student_id else ref_0.student_id end
             as c7, 
          ref_0.student_id2 as c8
        from 
          students as ref_0
        where ((select student_id from students)
               =
-- 303256490
 ref_0.student_id) 
          or (EXISTS (
            select  
                ref_4.student_id2 as c0, 
                ref_0.student_id as c1
              from 
                students as ref_4
              where ref_0.student_id is NULL))) as subq_0
  where cast(nullif(subq_0.c7,
      subq_0.c2) as DOUBLE) >=
-- 1825680229
 case when subq_0.c2 ==
-- 1504573876
 subq_0.c2 then subq_0.c7 else subq_0.c7 end
      )
select  
    34 as c0, 
    ref_5.c3 as c1, 
    ROUND
-- 1188382427
(
      cast(CONCAT
-- 518585745
(
        cast(ref_5.c3 as TEXT),
        cast(ref_5.c4 as DOUBLE)) as DOUBLE),
      cast(cast(null as TEXT) as TEXT)) as c2, 
    (select student_id from students)
       as c3, 
    ref_5.c6 as c4, 
    case when ((1<>1)) 
        and ((ref_5.c4 <=
-- 1774700216
 ref_5.c4) 
          or (EXISTS (
            select  
                ref_5.c1 as c0, 
                ref_5.c3 as c1
              from 
                jennifer_0 as ref_6
              where ref_6.c4 MOD
-- 1016300961
 (select student_id from students)
                  ))) then ref_5.c8 else ref_5.c8 end
       as c5, 
    ref_5.c0 as c6, 
    ASCII
-- 473367734
(
      cast(ref_5.c3 as TEXT)) as c7
  from 
    jennifer_0 as ref_5
  where ref_5.c4 MOD
-- 1016300961
 ref_5.c4
